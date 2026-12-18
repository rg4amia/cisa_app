class QuizQuestion {
  const QuizQuestion({
    required this.module,
    required this.text,
    required this.options,
    required this.answer,
    required this.explanation,
    this.id = '',
    this.distractors = const [],
  });

  /// [id] must stay stable between releases: the spaced-repetition deck keys on it.
  factory QuizQuestion.fromJson(int module, Map<String, dynamic> j, {String id = ''}) => QuizQuestion(
        id: id,
        distractors: ((j['d'] as List?) ?? const []).cast<String>(),
        module: module,
        text: j['q'] as String,
        options: (j['o'] as List).cast<String>(),
        answer: j['a'] as int,
        explanation: (j['e'] as String?) ?? '',
      );

  /// Stable identifier such as `q3-7` (QCM bank) or `e3-2` (evaluation bank); empty when unknown.
  final String id;

  /// Why each option is wrong, indexed like [options] (empty string at [answer]).
  /// Empty list when the question has no per-option explanation yet.
  final List<String> distractors;
  final int module;
  final String text;
  final List<String> options;
  final int answer;
  final String explanation;

  /// Explanation for option [i] when it is a wrong one, else null.
  String? whyWrong(int i) =>
      i != answer && i >= 0 && i < distractors.length && distractors[i].trim().isNotEmpty ? distractors[i] : null;
}

/// Scores are percentages (0-100).
class QuizResult {
  const QuizResult({required this.best, required this.last, required this.attempts});

  factory QuizResult.fromJson(Map<String, dynamic> j) =>
      QuizResult(best: j['best'] as int, last: j['last'] as int, attempts: j['attempts'] as int);

  final int best;
  final int last;
  final int attempts;

  Map<String, dynamic> toJson() => {'best': best, 'last': last, 'attempts': attempts};
}

/// Open question (part B or C of the end-of-module evaluation), self-graded out of 10.
class OpenQuestion {
  const OpenQuestion({required this.part, required this.text, required this.keyPoints});

  factory OpenQuestion.fromJson(Map<String, dynamic> j) => OpenQuestion(
        part: j['p'] as String,
        text: j['q'] as String,
        keyPoints: (j['k'] as List).cast<String>(),
      );

  final String part; // 'B' or 'C'
  final String text;
  final List<String> keyPoints;
}

class OpenEval {
  const OpenEval({required this.scenario, required this.items});

  factory OpenEval.fromJson(Map<String, dynamic> j) => OpenEval(
        scenario: j['scenario'] as String,
        items: (j['items'] as List).map((e) => OpenQuestion.fromJson(e as Map<String, dynamic>)).toList(),
      );

  final String scenario;
  final List<OpenQuestion> items;
}
