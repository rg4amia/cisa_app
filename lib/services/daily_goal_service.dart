import '../modules/activity/activity_controller.dart';

/// Pure helper to evaluate today's study goal from activity counters.
class DailyGoalService {
  const DailyGoalService._();

  static bool isReached(DayStats stats, {required int questionGoal, required int minuteGoal}) {
    return stats.answered >= questionGoal && stats.minutes >= minuteGoal;
  }

  static bool needsReminder(DayStats stats, {required int questionGoal, required int minuteGoal}) {
    return !isReached(stats, questionGoal: questionGoal, minuteGoal: minuteGoal);
  }

  static String summary(DayStats stats, {required int questionGoal, required int minuteGoal}) {
    final answered = stats.answered;
    final minutes = stats.minutes;
    final questionsLeft = (questionGoal - answered).clamp(0, questionGoal);
    final minutesLeft = (minuteGoal - minutes).clamp(0, minuteGoal);
    if (questionsLeft == 0 && minutesLeft == 0) {
      return 'Objectif du jour atteint';
    }
    if (questionsLeft > 0 && minutesLeft > 0) {
      return '$questionsLeft questions et $minutesLeft min restantes';
    }
    if (questionsLeft > 0) {
      return '$questionsLeft questions restantes';
    }
    return '$minutesLeft min restantes';
  }
}
