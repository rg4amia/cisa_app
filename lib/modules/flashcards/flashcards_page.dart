import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../activity/activity_controller.dart';
import '../modules/cisa_modules.dart';
import '../modules/module_annotations.dart';
import '../progress/progress_controller.dart';
import '../quiz/quiz_controller.dart';
import '../revision/srs_controller.dart';
import 'flashcard.dart';

const _sourceLabels = {
  CardSource.question: 'Questions',
  CardSource.keyPoints: 'Points clés',
  CardSource.annotation: 'Mes annotations',
};

/// Flip cards: think of the answer, flip, then rate yourself.
class FlashcardsPage extends StatefulWidget {
  const FlashcardsPage({super.key});

  static void open() => Get.to<void>(
        () => const FlashcardsPage(),
        transition: Transition.rightToLeftWithFade,
        duration: const Duration(milliseconds: 350),
      );

  @override
  State<FlashcardsPage> createState() => _FlashcardsPageState();
}

class _FlashcardsPageState extends State<FlashcardsPage> {
  final _sources = <CardSource>{CardSource.question, CardSource.keyPoints, CardSource.annotation};
  int? _module;
  List<Flashcard>? _deck; // null = setup screen
  int _i = 0;
  bool _flipped = false;
  int _known = 0;
  final _missed = <Flashcard>[];

  List<Flashcard> _cards() => FlashcardDeck.build(
        questions: Get.find<QuizController>().allQuestions,
        modules: cisaModules,
        annotations: Get.find<ModuleAnnotationController>().annotations.toList(),
        sources: _sources,
        module: _module,
      );

  void _start(List<Flashcard> cards) => setState(() {
        _deck = cards..shuffle();
        _i = 0;
        _flipped = false;
        _known = 0;
        _missed.clear();
      });

  void _rate(bool knew) {
    final card = _deck![_i];
    if (knew) {
      _known++;
    } else {
      _missed.add(card);
    }
    if (Get.isRegistered<ActivityController>()) Get.find<ActivityController>().logAnswer(correct: knew);
    // Question cards feed spaced repetition like any other answered question.
    if (card.question != null && Get.isRegistered<SrsController>()) {
      Get.find<SrsController>().record(card.question!, correct: knew);
    }
    setState(() {
      _i++;
      _flipped = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final deck = _deck;
    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: deck == null
                  ? _setup(context)
                  : _i >= deck.length
                      ? _summary(context, deck)
                      : _card(context, deck),
            ),
          ),
        ),
      ),
    );
  }

  Widget _setup(BuildContext context) {
    final theme = Theme.of(context);
    return Obx(() {
      if (!Get.find<QuizController>().ready.value) return const Center(child: CircularProgressIndicator());
      final count = _cards().length;
      return ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          Align(alignment: Alignment.centerLeft, child: IconButton.filledTonal(onPressed: Get.back, icon: const Icon(Icons.arrow_back_rounded))),
          const SizedBox(height: 8),
          const AppPageHeader(title: 'Flashcards', subtitle: 'Cherche la réponse, retourne la carte, puis note-toi honnêtement.'),
          const SizedBox(height: 20),
          const AppSectionTitle(title: 'CONTENU'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final s in CardSource.values)
                FilterChip(
                  label: Text(_sourceLabels[s]!),
                  selected: _sources.contains(s),
                  onSelected: (on) => setState(() => on ? _sources.add(s) : _sources.remove(s)),
                ),
            ],
          ),
          const SizedBox(height: 20),
          const AppSectionTitle(title: 'MODULE'),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ChoiceChip(label: const Text('Tous'), selected: _module == null, onSelected: (_) => setState(() => _module = null)),
              for (var m = 1; m <= ProgressController.totalModules; m++)
                ChoiceChip(label: Text('$m'), selected: _module == m, onSelected: (_) => setState(() => _module = m)),
            ],
          ),
          const SizedBox(height: 24),
          Builder(builder: (context) {
            final card = context.tint(AppTints.blue);
            final onCard = readableOn(card);
            return AppSurfaceCard(
              color: card,
              child: Text(
                count == 0
                    ? 'Aucune carte avec ces choix. Les annotations n’en donnent que si elles ont une note ou une étiquette.'
                    : '$count carte${count > 1 ? 's' : ''} dans ce paquet.',
                style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.9)),
              ),
            );
          }),
          const SizedBox(height: 16),
          FilledButton(onPressed: count == 0 ? null : () => _start(_cards()), child: const Text('Commencer')),
        ],
      );
    });
  }

  Widget _card(BuildContext context, List<Flashcard> deck) {
    final theme = Theme.of(context);
    final c = deck[_i];
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Row(
            children: [
              IconButton.filledTonal(onPressed: Get.back, icon: const Icon(Icons.close_rounded)),
              const SizedBox(width: 14),
              Expanded(child: AppProgressBar(value: _i / deck.length, height: 8)),
              const SizedBox(width: 14),
              Text('${_i + 1}/${deck.length}', style: theme.textTheme.titleMedium),
            ],
          ),
        ),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: GestureDetector(
              onTap: () => setState(() => _flipped = !_flipped),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 250),
                child: AppSurfaceCard(
                  key: ValueKey('${c.id}-$_flipped'),
                  color: context.tint(_flipped ? AppTints.green : AppTints.blue),
                  radius: 28,
                  padding: const EdgeInsets.all(24),
                  child: SizedBox(
                    width: double.infinity,
                    height: double.infinity,
                    child: SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '${_sourceLabels[c.source]!.toUpperCase()} · MODULE ${c.module} · ${_flipped ? 'RÉPONSE' : 'QUESTION'}',
                            style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6),
                          ),
                          const SizedBox(height: 16),
                          Text(_flipped ? c.back : c.front, style: (_flipped ? theme.textTheme.bodyLarge : theme.textTheme.titleLarge)?.copyWith(height: 1.45)),
                          if (!_flipped) ...[
                            const SizedBox(height: 24),
                            Text('Touche la carte pour la retourner', style: theme.textTheme.bodySmall),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: _flipped
              ? Row(
                  children: [
                    Expanded(child: OutlinedButton.icon(onPressed: () => _rate(false), icon: const Icon(Icons.replay_rounded), label: const Text('À revoir'))),
                    const SizedBox(width: 12),
                    Expanded(child: FilledButton.icon(onPressed: () => _rate(true), icon: const Icon(Icons.check_rounded), label: const Text('Je savais'))),
                  ],
                )
              : SizedBox(width: double.infinity, child: FilledButton(onPressed: () => setState(() => _flipped = true), child: const Text('Retourner'))),
        ),
      ],
    );
  }

  Widget _summary(BuildContext context, List<Flashcard> deck) {
    final theme = Theme.of(context);
    final retry = List.of(_missed);
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 32, 20, 32),
      children: [
        Text('$_known / ${deck.length}', style: theme.textTheme.displayMedium, textAlign: TextAlign.center),
        const SizedBox(height: 6),
        Text('cartes sues', style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
        const SizedBox(height: 8),
        if (_missed.isNotEmpty)
          Text(
            'Les ${_missed.where((c) => c.question != null).length} questions à revoir sont ajoutées à ta révision espacée.',
            style: theme.textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        const SizedBox(height: 24),
        if (retry.isNotEmpty) FilledButton(onPressed: () => _start(retry), child: Text('Refaire les ${retry.length} à revoir')),
        const SizedBox(height: 10),
        OutlinedButton(onPressed: () => setState(() => _deck = null), child: const Text('Changer de paquet')),
        TextButton(onPressed: Get.back, child: const Text('Terminer')),
      ],
    );
  }
}
