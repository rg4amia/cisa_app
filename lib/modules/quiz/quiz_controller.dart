import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter/services.dart' show rootBundle;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../modules/cisa_domains.dart';
import 'quiz_models.dart';

/// Loads the QCM bank (extracted from docs-rag) and stores scores locally.
class QuizController extends GetxController {
  static const passPct = 70;
  static const mockKey = 'mock';
  static const _prefsKey = 'quiz_results';

  final _bank = <int, List<QuizQuestion>>{};
  final _eval = <int, List<QuizQuestion>>{};
  final _open = <int, OpenEval>{};
  final ready = false.obs;
  final results = <String, QuizResult>{}.obs;

  @override
  void onInit() {
    super.onInit();
    _init();
  }

  Future<void> _init() async {
    for (var m = 1; m <= 14; m++) {
      try {
        final raw = await rootBundle.loadString('assets/qcm/module_$m.json');
        _bank[m] = (jsonDecode(raw) as List)
            .map((e) => QuizQuestion.fromJson(m, e as Map<String, dynamic>))
            .toList();
      } catch (e) {
        debugPrint('QCM module $m: $e');
      }
      try {
        final rawEval = await rootBundle.loadString('assets/eval/module_$m.json');
        _eval[m] = (jsonDecode(rawEval) as List)
            .map((e) => QuizQuestion.fromJson(m, e as Map<String, dynamic>))
            .toList();
      } catch (e) {
        debugPrint('Eval module $m: $e');
      }
      try {
        final rawOpen = await rootBundle.loadString('assets/eval_open/module_$m.json');
        _open[m] = OpenEval.fromJson(jsonDecode(rawOpen) as Map<String, dynamic>);
      } catch (e) {
        debugPrint('Eval ouverte module $m: $e');
      }
    }
    // Always leave the loading state, even if some banks failed to load.
    ready.value = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefsKey);
      if (raw != null) {
        (jsonDecode(raw) as Map<String, dynamic>).forEach((k, v) {
          results[k] = QuizResult.fromJson(v as Map<String, dynamic>);
        });
      }
    } catch (_) {}
  }

  List<QuizQuestion> questionsFor(int module) => List.of(_bank[module] ?? const []);

  /// End-of-module evaluation, part A (multiple choice).
  List<QuizQuestion> evalFor(int module) => List.of(_eval[module] ?? const []);

  int evalCountFor(int module) => _eval[module]?.length ?? 0;

  QuizResult? evalResultFor(int module) => results['e$module'];

  /// Parts B and C of the end-of-module evaluation.
  OpenEval? openFor(int module) => _open[module];

  /// Full evaluation score out of 100 (A: 40, B: 30, C: 30).
  QuizResult? fullResultFor(int module) => results['f$module'];

  int countFor(int module) => _bank[module]?.length ?? 0;

  int get totalQuestions => _bank.values.fold(0, (a, l) => a + l.length);

  /// Random questions across [modules] (default: all 14).
  List<QuizQuestion> mixed({int count = 20, List<int>? modules}) {
    final pool = (modules ?? List.generate(14, (i) => i + 1)).expand((m) => _bank[m] ?? const <QuizQuestion>[]).toList()
      ..shuffle();
    return pool.take(count).toList();
  }

  QuizResult? resultFor(int module) => results['m$module'];

  /// Average of the best score of each attempted module in the domain.
  int? domainScore(CisaDomain d) {
    final scores = [
      for (final m in CisaDomain.modulesOf(d.id))
        for (final k in ['m$m', 'e$m', 'f$m'])
          if (results[k] != null) results[k]!.best,
    ];
    if (scores.isEmpty) return null;
    return (scores.reduce((a, b) => a + b) / scores.length).round();
  }

  int attemptedIn(CisaDomain d) =>
      CisaDomain.modulesOf(d.id).where((m) => results['m$m'] != null || results['e$m'] != null || results['f$m'] != null).length;

  Future<void> record(String key, int correct, int total) async {
    if (total == 0) return;
    final pct = (correct * 100 / total).round();
    final old = results[key];
    results[key] = QuizResult(
      best: old == null || pct > old.best ? pct : old.best,
      last: pct,
      attempts: (old?.attempts ?? 0) + 1,
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_prefsKey, jsonEncode(results.map((k, v) => MapEntry(k, v.toJson()))));
    } catch (_) {}
  }
}
