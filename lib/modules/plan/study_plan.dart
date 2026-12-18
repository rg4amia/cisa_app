import 'dart:math';

/// What the learner does on a given day of the plan.
enum PlanKind { learn, review, mock, rest, exam }

class PlanDay {
  const PlanDay(this.day, this.kind, [this.modules = const []]);

  /// Day number (days since the Unix epoch, see `dayNumber`).
  final int day;
  final PlanKind kind;

  /// Course modules to study that day ([PlanKind.learn] only).
  final List<int> modules;
}

/// Builds the schedule from today to the exam date (pure, no UI, no storage).
///
/// * Modules not completed yet are spread, in order, over the learner's study days.
/// * The last days (a quarter of the time left, at most 14) are kept for revision:
///   spaced repetition, two full mock exams, and a light day before the exam.
class StudyPlan {
  const StudyPlan._();

  static const maxReviewDays = 14;

  /// Mock exams are planned this many days before the exam.
  static const mockOffsets = [9, 4];

  static int weekdayOf(int day) => DateTime.fromMillisecondsSinceEpoch(day * Duration.millisecondsPerDay, isUtc: true).weekday;

  static DateTime dateOf(int day) => DateTime.fromMillisecondsSinceEpoch(day * Duration.millisecondsPerDay, isUtc: true);

  /// [weekdays] uses DateTime weekday numbers (1 = Monday … 7 = Sunday).
  /// Returns an empty list when the exam is not in the future.
  static List<PlanDay> build({
    required int today,
    required int examDay,
    required List<int> remainingModules,
    required Set<int> weekdays,
  }) {
    if (examDay <= today) return const [];
    bool isStudy(int d) => weekdays.contains(weekdayOf(d));

    final reviewDays = min(maxReviewDays, (examDay - today) ~/ 4);
    final learnEnd = examDay - reviewDays - 1;

    final plan = <int, PlanDay>{};

    if (remainingModules.isNotEmpty) {
      var slots = [for (var d = today; d <= learnEnd; d++) if (isStudy(d)) d];
      if (slots.isEmpty) slots = [for (var d = today; d < examDay; d++) if (isStudy(d)) d];
      if (slots.isEmpty) slots = [today];
      final perDay = <int, List<int>>{};
      for (var k = 0; k < remainingModules.length; k++) {
        final slot = slots[k * slots.length ~/ remainingModules.length];
        perDay.putIfAbsent(slot, () => []).add(remainingModules[k]);
      }
      for (final e in perDay.entries) {
        plan[e.key] = PlanDay(e.key, PlanKind.learn, e.value);
      }
    }

    for (var d = max(today, learnEnd + 1); d < examDay; d++) {
      if (plan.containsKey(d)) continue;
      final toExam = examDay - d;
      if (toExam == 1) {
        plan[d] = PlanDay(d, PlanKind.rest);
      } else if (mockOffsets.contains(toExam)) {
        plan[d] = PlanDay(d, PlanKind.mock);
      } else if (isStudy(d)) {
        plan[d] = PlanDay(d, PlanKind.review);
      }
    }

    // Course already done: still plan the mock exams and some spaced-repetition days.
    if (remainingModules.isEmpty) {
      for (var d = today; d <= learnEnd; d++) {
        if (plan.containsKey(d)) continue;
        if (mockOffsets.contains(examDay - d)) {
          plan[d] = PlanDay(d, PlanKind.mock);
        } else if (isStudy(d)) {
          plan[d] = PlanDay(d, PlanKind.review);
        }
      }
    }

    plan[examDay] = PlanDay(examDay, PlanKind.exam);
    return (plan.values.toList()..sort((a, b) => a.day.compareTo(b.day)));
  }

  /// Most modules planned on one day: above 2 the pace is hard to hold.
  static int heaviestDay(List<PlanDay> plan) => plan.fold(0, (a, p) => max(a, p.modules.length));
}
