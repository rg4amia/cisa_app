import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../activity/activity_controller.dart';
import '../revision/srs_controller.dart';
import 'quiz_controller.dart';
import 'quiz_models.dart';

/// One question at a time, instant correction with the justified answer.
class QuizSessionPage extends StatefulWidget {
  const QuizSessionPage({
    super.key,
    required this.title,
    required this.questions,
    this.resultKey,
    this.continueLabel,
    this.onContinue,
  });

  final String title;
  final List<QuizQuestion> questions;

  /// When set, the result screen offers a button that continues the flow
  /// (e.g. to parts B and C of the evaluation), passing correct answers and total.
  final String? continueLabel;
  final void Function(int correct, int total)? onContinue;

  /// When set, the final score is saved under this key.
  final String? resultKey;

  static void open({
    required String title,
    required List<QuizQuestion> questions,
    String? resultKey,
    String? continueLabel,
    void Function(int correct, int total)? onContinue,
  }) {
    if (questions.isEmpty) return;
    Get.to<void>(
      () => QuizSessionPage(
        title: title,
        questions: questions,
        resultKey: resultKey,
        continueLabel: continueLabel,
        onContinue: onContinue,
      ),
      transition: Transition.downToUp,
      duration: const Duration(milliseconds: 350),
    );
  }

  @override
  State<QuizSessionPage> createState() => _QuizSessionPageState();
}

class _QuizSessionPageState extends State<QuizSessionPage> {
  int _i = 0;
  int? _selected;
  bool _validated = false;
  bool _finished = false;
  late List<int?> _answers = List.filled(widget.questions.length, null);

  QuizQuestion get _q => widget.questions[_i];
  int get _correct => [
        for (var i = 0; i < widget.questions.length; i++)
          if (_answers[i] == widget.questions[i].answer) 1,
      ].length;

  void _validate() {
    if (_selected == null) return;
    // Feed the spaced-repetition deck: misses enter it, correct reviews advance it.
    if (Get.isRegistered<SrsController>()) {
      Get.find<SrsController>().record(_q, correct: _selected == _q.answer);
    }
    if (Get.isRegistered<ActivityController>()) {
      Get.find<ActivityController>().logAnswer(correct: _selected == _q.answer);
    }
    setState(() {
      _validated = true;
      _answers[_i] = _selected;
    });
  }

  void _next() {
    if (_i + 1 >= widget.questions.length) {
      final key = widget.resultKey;
      if (key != null) Get.find<QuizController>().record(key, _correct, widget.questions.length);
      setState(() => _finished = true);
    } else {
      setState(() {
        _i++;
        _selected = null;
        _validated = false;
      });
    }
  }

  void _restart() => setState(() {
        _i = 0;
        _selected = null;
        _validated = false;
        _finished = false;
        _answers = List.filled(widget.questions.length, null);
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = widget.questions.length;

    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: _finished
                  ? _Result(
                      title: widget.title,
                      questions: widget.questions,
                      answers: _answers,
                      saved: widget.resultKey != null,
                      onRestart: _restart,
                      continueLabel: widget.continueLabel,
                      onContinue: widget.onContinue == null ? null : () => widget.onContinue!(_correct, widget.questions.length),
                    )
                  : Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
                          child: Row(
                            children: [
                              IconButton.filledTonal(onPressed: Get.back, icon: const Icon(Icons.close_rounded)),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(widget.title, style: theme.textTheme.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 6),
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(end: (_i + (_validated ? 1 : 0)) / total),
                                      duration: const Duration(milliseconds: 400),
                                      curve: Curves.easeOutCubic,
                                      builder: (_, v, _) => AppProgressBar(value: v, height: 8),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 14),
                              Text('${_i + 1}/$total', style: theme.textTheme.titleMedium),
                            ],
                          ),
                        ),
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            transitionBuilder: (child, anim) => FadeTransition(
                              opacity: anim,
                              child: SlideTransition(
                                position: Tween(begin: const Offset(0.06, 0), end: Offset.zero).animate(anim),
                                child: child,
                              ),
                            ),
                            child: SingleChildScrollView(
                              key: ValueKey(_i),
                              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                              child: _QuestionBody(
                                question: _q,
                                selected: _selected,
                                validated: _validated,
                                onSelect: (i) => setState(() => _selected = i),
                              ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                          child: FilledButton(
                            onPressed: _validated ? _next : (_selected == null ? null : _validate),
                            child: Text(
                              !_validated
                                  ? 'Valider'
                                  : (_i + 1 >= total ? 'Voir mon résultat' : 'Question suivante'),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

enum _OptState { idle, selected, correct, wrong, dim }

class _QuestionBody extends StatelessWidget {
  const _QuestionBody({
    required this.question,
    required this.selected,
    required this.validated,
    required this.onSelect,
  });

  final QuizQuestion question;
  final int? selected;
  final bool validated;
  final ValueChanged<int> onSelect;

  _OptState _stateOf(int i) {
    if (!validated) return i == selected ? _OptState.selected : _OptState.idle;
    if (i == question.answer) return _OptState.correct;
    if (i == selected) return _OptState.wrong;
    return _OptState.dim;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ok = selected == question.answer;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('MODULE ${question.module}', style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6)),
        const SizedBox(height: 8),
        Text(question.text, style: theme.textTheme.titleLarge?.copyWith(height: 1.35)),
        const SizedBox(height: 20),
        for (var i = 0; i < question.options.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _Option(
              letter: 'ABCD'[i],
              text: question.options[i],
              state: _stateOf(i),
              onTap: validated ? null : () => onSelect(i),
            ),
          ),
        if (validated)
          FadeSlideIn(
            offset: 14,
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 8),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: ok ? context.okFill : context.koFill,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(ok ? Icons.check_circle_rounded : Icons.cancel_rounded,
                          color: ok ? context.okLine : context.koLine),
                      const SizedBox(width: 8),
                      Text(ok ? 'Bonne réponse' : 'Bonne réponse : ${'ABCD'[question.answer]}',
                          style: theme.textTheme.titleMedium),
                    ],
                  ),
                  if (question.explanation.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(question.explanation,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.5, fontSize: 15)),
                  ],
                  WhyWrongList(question: question, picked: selected),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _Option extends StatelessWidget {
  const _Option({required this.letter, required this.text, required this.state, required this.onTap});

  final String letter;
  final String text;
  final _OptState state;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    final (fill, line, badge, icon) = switch (state) {
      _OptState.idle => (theme.colorScheme.surfaceContainerHighest, theme.colorScheme.outline.withValues(alpha: 0.5), theme.colorScheme.surface, null),
      _OptState.selected => (theme.colorScheme.surface, primary, primary, null),
      _OptState.correct => (context.okFill, context.okLine, context.okLine, Icons.check_rounded),
      _OptState.wrong => (context.koFill, context.koLine, context.koLine, Icons.close_rounded),
      _OptState.dim => (theme.colorScheme.surfaceContainerHighest, theme.colorScheme.outline.withValues(alpha: 0.5), theme.colorScheme.surface, null),
    };
    final onBadge = switch (state) {
      _OptState.idle || _OptState.dim => primary,
      _OptState.selected => theme.colorScheme.onPrimary,
      _OptState.correct => readableOn(context.okLine),
      _OptState.wrong => readableOn(context.koLine),
    };

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 250),
      opacity: state == _OptState.dim ? 0.5 : 1,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: line, width: 1.6),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: onTap,
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 32,
                    height: 32,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(color: badge, shape: BoxShape.circle),
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 200),
                      child: icon != null
                          ? Icon(icon, key: ValueKey(icon), size: 18, color: onBadge)
                          : Text(letter,
                              key: ValueKey(letter),
                              style: theme.textTheme.labelLarge?.copyWith(color: onBadge)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(top: 5),
                      child: Text(text, style: theme.textTheme.bodyLarge?.copyWith(height: 1.4)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Result extends StatefulWidget {
  const _Result({
    required this.title,
    required this.questions,
    required this.answers,
    required this.saved,
    required this.onRestart,
    this.continueLabel,
    this.onContinue,
  });

  final String title;
  final List<QuizQuestion> questions;
  final List<int?> answers;
  final bool saved;
  final VoidCallback onRestart;
  final String? continueLabel;
  final VoidCallback? onContinue;

  @override
  State<_Result> createState() => _ResultState();
}

class _ResultState extends State<_Result> {
  bool _review = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = widget.questions.length;
    final wrong = [
      for (var i = 0; i < total; i++)
        if (widget.answers[i] != widget.questions[i].answer) i,
    ];
    final correct = total - wrong.length;
    final pct = (correct * 100 / total).round();
    final pass = pct >= QuizController.passPct;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: pct / 100),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutCubic,
            builder: (_, v, _) => SizedBox(
              width: 180,
              height: 180,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: v,
                      strokeWidth: 14,
                      strokeCap: StrokeCap.round,
                      color: pass ? context.okLine : context.koLine,
                      backgroundColor: theme.colorScheme.surfaceContainerHighest,
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text('${(v * 100).round()} %', style: theme.textTheme.displayMedium),
                      Text('$correct / $total', style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        FadeSlideIn(
          delay: const Duration(milliseconds: 300),
          child: Column(
            children: [
              Text(
                pass ? 'Seuil atteint, bravo !' : 'Pas encore au seuil',
                style: theme.textTheme.headlineMedium,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 6),
              Text(
                'Seuil pédagogique du parcours : ${QuizController.passPct} %'
                '${widget.saved ? ' · score enregistré' : ''}',
                style: theme.textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FadeSlideIn(
          delay: const Duration(milliseconds: 450),
          child: Column(
            children: [
              if (wrong.isNotEmpty)
                OutlinedButton.icon(
                  onPressed: () => setState(() => _review = !_review),
                  icon: Icon(_review ? Icons.expand_less_rounded : Icons.fact_check_outlined),
                  label: Text(_review ? 'Masquer mes erreurs' : 'Revoir mes erreurs (${wrong.length})'),
                ),
              const SizedBox(height: 10),
              if (widget.onContinue != null) ...[
                FilledButton(onPressed: widget.onContinue, child: Text(widget.continueLabel ?? 'Continuer')),
                const SizedBox(height: 10),
                OutlinedButton(onPressed: widget.onRestart, child: const Text('Recommencer')),
              ] else
                FilledButton(onPressed: widget.onRestart, child: const Text('Recommencer')),
              const SizedBox(height: 10),
              TextButton(onPressed: Get.back, child: const Text('Terminer')),
            ],
          ),
        ),
        AnimatedSize(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: _review
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    for (final i in wrong) _Mistake(q: widget.questions[i], given: widget.answers[i]),
                  ],
                )
              : const SizedBox(width: double.infinity),
        ),
      ],
    );
  }
}

class _Mistake extends StatelessWidget {
  const _Mistake({required this.q, required this.given});

  final QuizQuestion q;
  final int? given;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('MODULE ${q.module}', style: theme.textTheme.labelMedium),
          const SizedBox(height: 6),
          Text(q.text, style: theme.textTheme.titleMedium?.copyWith(height: 1.35)),
          const SizedBox(height: 10),
          if (given != null)
            Text('Ta réponse : ${'ABCD'[given!]}. ${q.options[given!]}',
                style: theme.textTheme.bodyMedium?.copyWith(color: context.koLine, fontWeight: FontWeight.w700)),
          const SizedBox(height: 4),
          Text('Bonne réponse : ${'ABCD'[q.answer]}. ${q.options[q.answer]}',
              style: theme.textTheme.bodyMedium?.copyWith(color: context.okLine, fontWeight: FontWeight.w700)),
          if (q.explanation.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(q.explanation, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurface, height: 1.45)),
          ],
          WhyWrongList(question: q, picked: given),
        ],
      ),
    );
  }
}

/// Per-option explanation of why each wrong answer is wrong; the option the learner
/// picked comes first. Renders nothing for questions without such explanations.
class WhyWrongList extends StatelessWidget {
  const WhyWrongList({super.key, required this.question, this.picked});

  final QuizQuestion question;
  final int? picked;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final wrong = [
      for (var i = 0; i < question.options.length; i++)
        if (question.whyWrong(i) != null) i,
    ]..sort((a, b) => (a == picked ? 0 : 1).compareTo(b == picked ? 0 : 1));
    if (wrong.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('POURQUOI LES AUTRES SONT FAUSSES', style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6)),
          const SizedBox(height: 6),
          for (final i in wrong)
            Padding(
              padding: const EdgeInsets.only(bottom: 6),
              child: Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: '${'ABCD'[i]}${i == picked ? ' (ta réponse)' : ''} : ',
                      style: TextStyle(fontWeight: FontWeight.w800, color: i == picked ? context.koLine : null),
                    ),
                    TextSpan(text: question.whyWrong(i)),
                  ],
                ),
                style: theme.textTheme.bodyMedium?.copyWith(height: 1.45),
              ),
            ),
        ],
      ),
    );
  }
}
