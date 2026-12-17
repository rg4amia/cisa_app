import 'package:cisa_app/modules/modules/cisa_domains.dart';
import 'package:cisa_app/modules/quiz/quiz_controller.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('la banque QCM se charge et les scores par domaine se calculent', () async {
    SharedPreferences.setMockInitialValues({});
    final quiz = QuizController()..onInit();
    // onInit starts async loading; wait for it.
    for (var i = 0; i < 100 && !quiz.ready.value; i++) {
      await Future<void>.delayed(const Duration(milliseconds: 20));
    }

    expect(quiz.ready.value, isTrue);
    expect(quiz.totalQuestions, 220);
    expect(quiz.countFor(1), 20);
    expect(quiz.countFor(3), 15);
    for (var m = 1; m <= 14; m++) {
      for (final q in quiz.questionsFor(m)) {
        expect(q.options.length, 4);
        expect(q.answer, inInclusiveRange(0, 3));
      }
    }
    var evalTotal = 0;
    for (var m = 1; m <= 14; m++) {
      expect(quiz.evalCountFor(m), 10);
      evalTotal += quiz.evalCountFor(m);
      for (final q in quiz.evalFor(m)) {
        expect(q.options.length, 4);
        expect(q.options.every((o) => o.trim().isNotEmpty), isTrue);
        expect(q.answer, inInclusiveRange(0, 3));
      }
    }
    expect(evalTotal, 140);
    for (var m = 1; m <= 14; m++) {
      final open = quiz.openFor(m)!;
      expect(open.items.length, 6);
      expect(open.items.where((i) => i.part == 'B').length, 3);
      expect(open.items.where((i) => i.part == 'C').length, 3);
      expect(open.scenario.length, greaterThan(60));
      expect(open.items.every((i) => i.keyPoints.isNotEmpty), isTrue);
    }
    await quiz.record('f14', 85, 100);
    expect(quiz.fullResultFor(14)!.best, 85);
    expect(quiz.mixed(count: 20).length, 20);
    expect(quiz.mixed(count: 15, modules: CisaDomain.modulesOf(4)).every((q) => q.module >= 12), isTrue);

    expect(quiz.domainScore(CisaDomain.d1), isNull);
    await quiz.record('m2', 12, 15); // 80
    await quiz.record('m3', 9, 15); // 60
    await quiz.record('m3', 6, 15); // 40, best stays 60
    expect(quiz.resultFor(3)!.best, 60);
    expect(quiz.resultFor(3)!.attempts, 2);
    expect(quiz.domainScore(CisaDomain.d1), 70);
  });
}
