import 'package:cisa_app/modules/activity/activity_controller.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('Streak', () {
    test('sans activité, la série est nulle', () {
      expect(Streak.current({}, 100), 0);
    });

    test('compte les jours consécutifs jusqu’à aujourd’hui', () {
      expect(Streak.current({98, 99, 100}, 100), 3);
    });

    test('aujourd’hui pas encore étudié ne casse pas la série', () {
      expect(Streak.current({97, 98, 99}, 100), 3);
    });

    test('un jour manqué casse la série', () {
      expect(Streak.current({95, 96, 98}, 100), 0);
      expect(Streak.current({95, 96, 99, 100}, 100), 2);
    });

    test('meilleure série', () {
      expect(Streak.best({1, 2, 3, 7, 8, 20}), 3);
      expect(Streak.best({}), 0);
    });
  });

  group('DayStats', () {
    test('actif dès une réponse, un module ou 5 min', () {
      expect(const DayStats().isActive, isFalse);
      expect(const DayStats(answered: 1).isActive, isTrue);
      expect(const DayStats(modules: 1).isActive, isTrue);
      expect(const DayStats(seconds: 299).isActive, isFalse);
      expect(const DayStats(seconds: 300).isActive, isTrue);
    });

    test('aller-retour JSON', () {
      final s = DayStats.fromJson(const DayStats(answered: 4, correct: 3, seconds: 125, modules: 1).toJson());
      expect((s.answered, s.correct, s.minutes, s.modules), (4, 3, 2, 1));
    });
  });
}
