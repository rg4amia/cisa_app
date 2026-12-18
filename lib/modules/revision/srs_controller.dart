import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../quiz/quiz_controller.dart';
import '../quiz/quiz_models.dart';

/// Whole days since the Unix epoch for the local calendar date of [d].
int dayNumber(DateTime d) => DateTime.utc(d.year, d.month, d.day).millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;

/// Schedule of one question in the spaced-repetition deck.
class SrsCard {
  const SrsCard({required this.ease, required this.reps, required this.interval, required this.due, required this.lapses});

  factory SrsCard.fromJson(Map<String, dynamic> j) => SrsCard(
        ease: (j['ease'] as num).toDouble(),
        reps: j['reps'] as int,
        interval: j['interval'] as int,
        due: j['due'] as int,
        lapses: j['lapses'] as int,
      );

  /// SM-2 ease factor (never below 1.3).
  final double ease;

  /// Successful reviews in a row since the last miss.
  final int reps;

  /// Current gap, in days, between two reviews.
  final int interval;

  /// Day number (see [dayNumber]) on which the question is due.
  final int due;

  /// How many times the question was missed.
  final int lapses;

  bool isDue(int today) => due <= today;

  Map<String, dynamic> toJson() => {'ease': ease, 'reps': reps, 'interval': interval, 'due': due, 'lapses': lapses};
}

/// SM-2 variant with fixed first steps: a missed question comes back at
/// D+1, then D+3, D+7, then each gap is multiplied by the ease factor.
class Sm2 {
  const Sm2._();

  static const initialEase = 2.5;
  static const minEase = 1.3;
  static const steps = [3, 7];

  /// New card state after an answer, or null if the question stays out of the deck
  /// (a question that was never missed is not tracked).
  static SrsCard? next(SrsCard? card, {required bool correct, required int today}) {
    if (!correct) {
      final ease = card == null ? initialEase : (card.ease - 0.2).clamp(minEase, 3.0).toDouble();
      return SrsCard(ease: ease, reps: 0, interval: 1, due: today + 1, lapses: (card?.lapses ?? 0) + 1);
    }
    if (card == null) return null;
    // A correct answer before the due date is practice, not a review: nothing moves.
    if (!card.isDue(today)) return card;
    final reps = card.reps + 1;
    final interval = reps <= steps.length ? steps[reps - 1] : (card.interval * card.ease).round();
    return SrsCard(ease: card.ease, reps: reps, interval: interval, due: today + interval, lapses: card.lapses);
  }
}

/// Deck of questions the learner missed, with their review schedule (stored locally).
class SrsController extends GetxController {
  static const _key = 'srs_cards';
  static const sessionSize = 20;

  final cards = <String, SrsCard>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _load();
  }

  int get _today => dayNumber(DateTime.now());

  /// Ids due today or overdue, most overdue first.
  List<String> dueIds() {
    final today = _today;
    final due = cards.entries.where((e) => e.value.isDue(today)).toList()..sort((a, b) => a.value.due.compareTo(b.value.due));
    return [for (final e in due) e.key];
  }

  int get dueCount => dueIds().length;

  /// Questions in the deck that are not due yet.
  int get upcomingCount => cards.length - dueCount;

  /// Due questions resolved against the banks, capped to one session.
  List<QuizQuestion> dueQuestions({int limit = sessionSize}) {
    final quiz = Get.find<QuizController>();
    return [
      for (final id in dueIds())
        if (quiz.byId(id) != null) quiz.byId(id)!,
    ].take(limit).toList();
  }

  /// Records an answer; questions without id are ignored.
  Future<void> record(QuizQuestion q, {required bool correct}) async {
    if (q.id.isEmpty) return;
    final next = Sm2.next(cards[q.id], correct: correct, today: _today);
    if (next == null) return;
    cards[q.id] = next;
    await _save();
  }

  Future<void> reset() async {
    cards.clear();
    await _save();
  }

  Future<void> _load() async {
    try {
      final raw = (await SharedPreferences.getInstance()).getString(_key);
      if (raw == null) return;
      (jsonDecode(raw) as Map<String, dynamic>).forEach((k, v) {
        cards[k] = SrsCard.fromJson(v as Map<String, dynamic>);
      });
    } catch (_) {
      // A corrupt deck is dropped rather than blocking the app.
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_key, jsonEncode(cards.map((k, v) => MapEntry(k, v.toJson()))));
    } catch (_) {}
  }
}
