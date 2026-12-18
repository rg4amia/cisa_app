import 'dart:math';

import 'package:cisa_app/modules/exam/mock_exam.dart';
import 'package:cisa_app/modules/flashcards/flashcard.dart';
import 'package:cisa_app/modules/modules/cisa_modules.dart';
import 'package:cisa_app/modules/modules/module_annotations.dart';
import 'package:cisa_app/modules/quiz/quiz_models.dart';
import 'package:cisa_app/modules/plan/study_plan.dart';
import 'package:cisa_app/modules/quiz/quiz_controller.dart';
import 'package:cisa_app/modules/quiz/weak_points_card.dart';
import 'package:cisa_app/modules/revision/srs_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('SM-2', () {
    test('une question jamais ratée reste hors du paquet', () {
      expect(Sm2.next(null, correct: true, today: 100), isNull);
    });

    test('un échec revient à J+1, puis J+3, J+7, puis espacement croissant', () {
      var c = Sm2.next(null, correct: false, today: 100)!;
      expect(c.due, 101);
      c = Sm2.next(c, correct: true, today: 101)!;
      expect(c.due, 104); // +3
      c = Sm2.next(c, correct: true, today: 104)!;
      expect(c.due, 111); // +7
      c = Sm2.next(c, correct: true, today: 111)!;
      expect(c.interval, (7 * 2.5).round());
      expect(c.due, 111 + c.interval);
    });

    test('un nouvel échec remet à J+1 et baisse la facilité sans passer sous 1,3', () {
      var c = Sm2.next(null, correct: false, today: 0)!;
      for (var i = 0; i < 20; i++) {
        c = Sm2.next(c, correct: false, today: i)!;
      }
      expect(c.ease, Sm2.minEase);
      expect(c.interval, 1);
      expect(c.reps, 0);
      expect(c.lapses, 21);
    });

    test('une bonne réponse avant l’échéance ne fait pas avancer le calendrier', () {
      final c = Sm2.next(null, correct: false, today: 100)!; // due 101
      expect(Sm2.next(c, correct: true, today: 100), same(c));
    });
  });

  group('examen blanc', () {
    test('les quotas suivent 18/18/12/26 (renormalisés sur 74 %) et totalisent le nombre demandé', () {
      for (final total in [150, 100, 20, 7, 1]) {
        expect(MockExam.quotas(total).values.reduce((a, b) => a + b), total);
      }
      final q = MockExam.quotas(150);
      const weights = {1: 18, 2: 18, 3: 12, 4: 26};
      for (final e in weights.entries) {
        expect((q[e.key]! - 150 * e.value / 74).abs(), lessThan(1), reason: 'domaine ${e.key}');
      }
      expect(q[4], greaterThan(q[1]!));
      expect(q[3], lessThan(q[1]!));
    });

    test('le score 200-800 est linéaire avec seuil à 450', () {
      expect(MockExam.scaledScore(0, 150), 200);
      expect(MockExam.scaledScore(150, 150), 800);
      expect(MockExam.scaledScore(75, 150), 500);
      expect(MockExam.passed(62, 150), isFalse); // 448
      expect(MockExam.passed(63, 150), isTrue); // 452
      expect(MockExam.scaledScore(63, 150), 452);
      expect(MockExam.scaledScore(0, 0), 200);
    });

    test('composition sur la vraie banque : sans doublon, domaines respectés', () async {
      SharedPreferences.setMockInitialValues({});
      final quiz = QuizController()..onInit();
      for (var i = 0; i < 100 && !quiz.ready.value; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final all = quiz.allQuestions;
      expect(all.map((q) => q.id).toSet().length, all.length, reason: 'ids uniques');
      expect(all.every((q) => quiz.byId(q.id)?.text == q.text), isTrue);
      expect(quiz.byId('q99-0'), isNull);
      expect(quiz.byId('n’importe quoi'), isNull);

      final exam = MockExam.compose(all, random: Random(1));
      expect(exam.length, MockExam.questionCount);
      expect(exam.map((q) => q.text.trim().toLowerCase()).toSet().length, exam.length);
      final stats = MockExam.byDomain(exam, List.filled(exam.length, null));
      expect(stats.fold<int>(0, (a, s) => a + s.total), exam.length);
      final quotas = MockExam.quotas(MockExam.questionCount);
      for (final s in stats) {
        expect(s.total, quotas[s.domain.id], reason: s.domain.name);
      }
    });

    test('compose complète depuis les autres domaines si un domaine manque de questions', () async {
      SharedPreferences.setMockInitialValues({});
      final quiz = QuizController()..onInit();
      for (var i = 0; i < 100 && !quiz.ready.value; i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
      }
      final onlyD4 = quiz.allQuestions.where((q) => q.module >= 12).toList();
      final exam = MockExam.compose(onlyD4, total: 40, random: Random(2));
      expect(exam.length, 40);
    });
  });

  group('plan d’examen', () {
    const mondayToFriday = {1, 2, 3, 4, 5};
    // 2026-12-21 is a Monday.
    final today = dayNumber(DateTime(2026, 12, 21));

    test('date passée ou aujourd’hui : pas de plan', () {
      expect(StudyPlan.build(today: today, examDay: today, remainingModules: [1], weekdays: mondayToFriday), isEmpty);
      expect(StudyPlan.build(today: today, examDay: today - 3, remainingModules: [1], weekdays: mondayToFriday), isEmpty);
    });

    test('tous les modules restants sont planifiés, dans l’ordre, avant la phase de révision', () {
      final exam = today + 90;
      final plan = StudyPlan.build(today: today, examDay: exam, remainingModules: [for (var m = 1; m <= 14; m++) m], weekdays: mondayToFriday);
      final learn = plan.where((p) => p.kind == PlanKind.learn).toList();
      expect(learn.expand((p) => p.modules).toList(), [for (var m = 1; m <= 14; m++) m]);
      expect(learn.every((p) => mondayToFriday.contains(StudyPlan.weekdayOf(p.day))), isTrue);
      final lastLearn = learn.last.day;
      final firstReview = plan.firstWhere((p) => p.kind != PlanKind.learn).day;
      expect(lastLearn, lessThan(exam - 1));
      expect(plan.last.kind, PlanKind.exam);
      expect(plan.last.day, exam);
      expect(plan.where((p) => p.kind == PlanKind.mock).map((p) => exam - p.day), unorderedEquals([9, 4]));
      expect(plan.firstWhere((p) => p.day == exam - 1).kind, PlanKind.rest);
      expect(firstReview, greaterThan(lastLearn - 1));
      expect(StudyPlan.heaviestDay(plan), lessThanOrEqualTo(1));
    });

    test('délai très court : tout est quand même planifié et le rythme serré est visible', () {
      final exam = today + 6;
      final plan = StudyPlan.build(today: today, examDay: exam, remainingModules: [for (var m = 1; m <= 14; m++) m], weekdays: mondayToFriday);
      expect(plan.where((p) => p.kind == PlanKind.learn).expand((p) => p.modules).length, 14);
      expect(StudyPlan.heaviestDay(plan), greaterThan(2));
      expect(plan.every((p) => p.day >= today && p.day <= exam), isTrue);
    });

    test('cours terminé : examens blancs et révision, aucun module', () {
      final plan = StudyPlan.build(today: today, examDay: today + 30, remainingModules: [], weekdays: mondayToFriday);
      expect(plan.any((p) => p.kind == PlanKind.learn), isFalse);
      expect(plan.where((p) => p.kind == PlanKind.mock).length, 2);
      expect(plan.any((p) => p.kind == PlanKind.review), isTrue);
    });
  });

  test('domaines faibles : les moins bons parmi ceux testés, jamais un domaine non testé', () {
    expect(weakestDomains({0: null, 1: null, 2: null, 3: null, 4: null}), isEmpty);
    final w = weakestDomains({0: 90, 1: 40, 2: null, 3: 55, 4: 70});
    expect(w.map((d) => d.id), [1, 3]);
    expect(weakestDomains({0: null, 1: 80, 2: null, 3: null, 4: null}).map((d) => d.id), [1]);
  });

  test('flashcards : une carte par question, par module et par annotation exploitable', () {
    const q = QuizQuestion(id: 'q1-0', module: 1, text: 'Q ?', options: ['a', 'b', 'c', 'd'], answer: 2, explanation: 'Parce que.');
    const empty = LearnerAnnotation(id: '1', module: 2, anchor: 'x', quote: 'passage');
    const noted = LearnerAnnotation(id: '2', module: 2, anchor: 'x', quote: 'passage', note: 'ma note', tags: ['COSO']);
    List<Flashcard> build(Set<CardSource> s, [int? module]) => FlashcardDeck.build(
          questions: [q],
          modules: cisaModules,
          annotations: [empty, noted],
          sources: s,
          module: module,
        );

    expect(build({CardSource.question}).single.back, 'c\n\nParce que.');
    expect(build({CardSource.question}).single.question, same(q));
    expect(build({CardSource.keyPoints}).length, cisaModules.length);
    final notes = build({CardSource.annotation});
    expect(notes.length, 1, reason: 'sans note ni étiquette, pas de réponse');
    expect(notes.single.back, 'ma note\n\n#COSO');
    expect(build(CardSource.values.toSet(), 2).every((c) => c.module == 2), isTrue);
    expect(build({}), isEmpty);
  });

  test('explication des distracteurs : chaque mauvaise option de chaque question est expliquée', () async {
    SharedPreferences.setMockInitialValues({});
    final quiz = QuizController()..onInit();
    for (var i = 0; i < 100 && !quiz.ready.value; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }
    final all = quiz.allQuestions;
    expect(all, isNotEmpty);
    for (final q in all) {
      expect(q.distractors.length, q.options.length, reason: q.id);
      for (var i = 0; i < q.options.length; i++) {
        if (i == q.answer) {
          expect(q.whyWrong(i), isNull, reason: '${q.id}: la bonne réponse n’a pas d’explication d’erreur');
        } else {
          expect(q.whyWrong(i), isNotNull, reason: '${q.id} option $i');
          expect(q.whyWrong(i)!.length, greaterThan(15), reason: '${q.id} option $i');
        }
      }
    }
  });
}
