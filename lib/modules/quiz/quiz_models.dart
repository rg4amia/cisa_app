class QuizQuestion {
  const QuizQuestion({
    required this.module,
    required this.text,
    required this.options,
    required this.answer,
    required this.explanation,
  });

  factory QuizQuestion.fromJson(int module, Map<String, dynamic> j) => QuizQuestion(
        module: module,
        text: j['q'] as String,
        options: (j['o'] as List).cast<String>(),
        answer: j['a'] as int,
        explanation: (j['e'] as String?) ?? '',
      );

  final int module;
  final String text;
  final List<String> options;
  final int answer;
  final String explanation;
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
