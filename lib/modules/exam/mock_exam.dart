import 'dart:math';

import '../modules/cisa_domains.dart';
import '../quiz/quiz_models.dart';

/// Correct answers for one domain in a mock exam.
class DomainStat {
  const DomainStat(this.domain, this.correct, this.total);

  final CisaDomain domain;
  final int correct;
  final int total;

  int get pct => total == 0 ? 0 : (correct * 100 / total).round();
}

/// Rules and maths of the full-length mock exam (pure, no UI).
class MockExam {
  const MockExam._();

  static const questionCount = 150;
  static const duration = Duration(hours: 4);
  static const minScaled = 200;
  static const maxScaled = 800;
  static const passScaled = 450;

  /// The exam covers four domains: the foundations module (role, ethics, ITAF)
  /// belongs to the audit process, so it is counted in domain 1.
  static CisaDomain domainOf(int module) {
    final d = CisaDomain.forModule(module);
    return d.id == 0 ? CisaDomain.d1 : d;
  }

  static const _examDomains = [CisaDomain.d1, CisaDomain.d2, CisaDomain.d3, CisaDomain.d4];

  static int _weightOf(CisaDomain d) => int.parse(d.weight!.replaceAll(RegExp(r'\D'), ''));

  /// Questions per domain id for [total] questions, proportional to the domain
  /// weights (largest-remainder rounding so the quotas always add up to [total]).
  static Map<int, int> quotas(int total) {
    final weightSum = _examDomains.fold<int>(0, (a, d) => a + _weightOf(d));
    final exact = {for (final d in _examDomains) d.id: total * _weightOf(d) / weightSum};
    final quota = {for (final e in exact.entries) e.key: e.value.floor()};
    var left = total - quota.values.fold<int>(0, (a, b) => a + b);
    final byRemainder = exact.keys.toList()
      ..sort((a, b) => (exact[b]! - exact[b]!.floor()).compareTo(exact[a]! - exact[a]!.floor()));
    for (var i = 0; left > 0; i = (i + 1) % byRemainder.length, left--) {
      quota[byRemainder[i]] = quota[byRemainder[i]]! + 1;
    }
    return quota;
  }

  /// Draws [total] distinct questions following [quotas]. A domain with too few
  /// questions is topped up from the others, so the exam is never shorter than the pool allows.
  static List<QuizQuestion> compose(List<QuizQuestion> pool, {int total = questionCount, Random? random}) {
    final rng = random ?? Random();
    final seen = <String>{};
    final unique = [
      for (final q in pool)
        if (seen.add(q.text.trim().toLowerCase())) q,
    ];
    final picked = <QuizQuestion>[];
    final rest = <QuizQuestion>[];
    final quota = quotas(total);
    for (final d in _examDomains) {
      final group = unique.where((q) => domainOf(q.module).id == d.id).toList()..shuffle(rng);
      final take = min(quota[d.id]!, group.length);
      picked.addAll(group.take(take));
      rest.addAll(group.skip(take));
    }
    rest.shuffle(rng);
    picked.addAll(rest.take(max(0, total - picked.length)));
    return picked..shuffle(rng);
  }

  /// Linear estimate on the 200-800 scale (ISACA's real scaling is not public).
  static int scaledScore(int correct, int total) =>
      total == 0 ? minScaled : minScaled + ((maxScaled - minScaled) * correct / total).round();

  static bool passed(int correct, int total) => scaledScore(correct, total) >= passScaled;

  static List<DomainStat> byDomain(List<QuizQuestion> questions, List<int?> answers) {
    return [
      for (final d in _examDomains)
        DomainStat(
          d,
          [
            for (var i = 0; i < questions.length; i++)
              if (domainOf(questions[i].module).id == d.id && answers[i] == questions[i].answer) i,
          ].length,
          questions.where((q) => domainOf(q.module).id == d.id).length,
        ),
    ];
  }
}
