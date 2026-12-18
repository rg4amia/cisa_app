import '../modules/cisa_modules.dart';
import '../modules/module_annotations.dart';
import '../quiz/quiz_models.dart';

enum CardSource { question, keyPoints, annotation }

class Flashcard {
  const Flashcard({required this.id, required this.module, required this.source, required this.front, required this.back, this.question});

  final String id;
  final int module;
  final CardSource source;
  final String front;
  final String back;

  /// Set for [CardSource.question]: the rating then feeds spaced repetition.
  final QuizQuestion? question;
}

/// Builds flashcards from the course content (pure, no UI).
class FlashcardDeck {
  const FlashcardDeck._();

  static const letters = 'ABCD';

  /// Recall card: the question without its options, answered by the right option and its explanation.
  static Flashcard fromQuestion(QuizQuestion q) => Flashcard(
        id: q.id.isEmpty ? 'x-${q.text.hashCode}' : q.id,
        module: q.module,
        source: CardSource.question,
        front: q.text,
        back: q.explanation.isEmpty ? q.options[q.answer] : '${q.options[q.answer]}\n\n${q.explanation}',
        question: q,
      );

  /// One card per module: its title on the front, the points to remember on the back.
  static Flashcard fromModule(CisaModuleContent m) => Flashcard(
        id: 'k${m.module}',
        module: m.module,
        source: CardSource.keyPoints,
        front: 'Module ${m.module}\n${m.title}\n\nQu’est-ce qu’il faut retenir ?',
        back: m.keyPoints.map((p) => '• $p').join('\n'),
      );

  /// Selected passage on the front; the learner's note and tags on the back.
  /// Annotations with neither note nor tags carry no answer, so they are skipped.
  static Flashcard? fromAnnotation(LearnerAnnotation a) {
    final note = a.note?.trim() ?? '';
    final tags = a.tags.where((t) => t.trim().isNotEmpty).toList();
    if (note.isEmpty && tags.isEmpty) return null;
    return Flashcard(
      id: 'a${a.id}',
      module: a.module,
      source: CardSource.annotation,
      front: a.quote,
      back: [if (note.isNotEmpty) note, if (tags.isNotEmpty) tags.map((t) => '#$t').join(' ')].join('\n\n'),
    );
  }

  /// [module] null = all modules.
  static List<Flashcard> build({
    required List<QuizQuestion> questions,
    required List<CisaModuleContent> modules,
    required List<LearnerAnnotation> annotations,
    required Set<CardSource> sources,
    int? module,
  }) {
    final cards = <Flashcard>[
      if (sources.contains(CardSource.question)) ...questions.map(fromQuestion),
      if (sources.contains(CardSource.keyPoints)) ...modules.where((m) => m.keyPoints.isNotEmpty).map(fromModule),
      if (sources.contains(CardSource.annotation))
        for (final a in annotations) ?fromAnnotation(a),
    ];
    return module == null ? cards : cards.where((c) => c.module == module).toList();
  }
}
