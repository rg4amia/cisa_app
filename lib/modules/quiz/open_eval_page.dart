import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import 'quiz_controller.dart';
import 'quiz_models.dart';
import 'quiz_session_page.dart';

/// Parts B and C of the end-of-module evaluation: write an answer, compare it
/// with the expected key points, then self-grade out of 10.
class OpenEvalPage extends StatefulWidget {
  const OpenEvalPage({super.key, required this.module, required this.eval, required this.partAPoints});

  final int module;
  final OpenEval eval;

  /// Points earned in part A (out of 40).
  final int partAPoints;

  /// Runs the full evaluation: part A (QCM), then parts B and C.
  static void startFull(int module) {
    final quiz = Get.find<QuizController>();
    final open = quiz.openFor(module);
    final questions = quiz.evalFor(module);
    if (open == null || questions.isEmpty) return;
    QuizSessionPage.open(
      title: 'Module $module · Évaluation · partie A',
      questions: questions,
      continueLabel: 'Continuer : parties B et C',
      onContinue: (correct, total) {
        final points = total == 0 ? 0 : (correct * 40 / total).round();
        Get.off<void>(
          () => OpenEvalPage(module: module, eval: open, partAPoints: points),
          transition: Transition.rightToLeftWithFade,
        );
      },
    );
  }

  @override
  State<OpenEvalPage> createState() => _OpenEvalPageState();
}

class _OpenEvalPageState extends State<OpenEvalPage> {
  int _i = 0;
  bool _revealed = false;
  bool _done = false;
  late final List<int?> _grades = List.filled(widget.eval.items.length, null);
  late final List<TextEditingController> _notes =
      List.generate(widget.eval.items.length, (_) => TextEditingController());

  OpenQuestion get _q => widget.eval.items[_i];
  int get _bPoints => _sum('B');
  int get _cPoints => _sum('C');
  int get _total => widget.partAPoints + _bPoints + _cPoints;

  int _sum(String part) {
    var t = 0;
    for (var i = 0; i < widget.eval.items.length; i++) {
      if (widget.eval.items[i].part == part) t += _grades[i] ?? 0;
    }
    return t;
  }

  @override
  void dispose() {
    for (final c in _notes) {
      c.dispose();
    }
    super.dispose();
  }

  void _next() {
    if (_i + 1 >= widget.eval.items.length) {
      Get.find<QuizController>().record('f${widget.module}', _total, 100);
      setState(() => _done = true);
    } else {
      setState(() {
        _i++;
        _revealed = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = widget.eval.items.length;

    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 760),
              child: _done
                  ? _FullResult(
                      module: widget.module,
                      a: widget.partAPoints,
                      b: _bPoints,
                      c: _cPoints,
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
                                    Text('Module ${widget.module} · Évaluation · parties B et C',
                                        style: theme.textTheme.labelLarge, maxLines: 1, overflow: TextOverflow.ellipsis),
                                    const SizedBox(height: 6),
                                    TweenAnimationBuilder<double>(
                                      tween: Tween(end: (_i + (_grades[_i] != null ? 1 : 0)) / total),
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
                              child: _body(context),
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
                          child: FilledButton(
                            onPressed: !_revealed
                                ? () => setState(() => _revealed = true)
                                : (_grades[_i] == null ? null : _next),
                            child: Text(
                              !_revealed
                                  ? 'Voir les éléments de réponse'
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

  Widget _body(BuildContext context) {
    final theme = Theme.of(context);
    final isC = _q.part == 'C';
    final grade = _grades[_i];
    final contextCard = context.tint(AppTints.blue);
    final onContext = readableOn(contextCard);
    final answerCard = context.tint(AppTints.green);
    final onAnswer = readableOn(answerCard);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          isC ? 'PARTIE C · MINI-CAS (30 POINTS)' : 'PARTIE B · QUESTIONS (30 POINTS)',
          style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6),
        ),
        const SizedBox(height: 10),
        if (isC)
          Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: contextCard, borderRadius: BorderRadius.circular(20)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.article_outlined, size: 18, color: onContext),
                    const SizedBox(width: 8),
                    Text('Contexte', style: theme.textTheme.titleMedium?.copyWith(color: onContext)),
                  ],
                ),
                const SizedBox(height: 8),
                Text(widget.eval.scenario, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5, fontSize: 15, color: onContext)),
              ],
            ),
          ),
        Text(_q.text, style: theme.textTheme.titleLarge?.copyWith(height: 1.35)),
        const SizedBox(height: 16),
        TextField(
          controller: _notes[_i],
          minLines: 4,
          maxLines: 10,
          enabled: !_revealed,
          decoration: const InputDecoration(hintText: 'Écris ta réponse ici avant de voir les éléments attendus…'),
        ),
        if (_revealed) ...[
          const SizedBox(height: 16),
          FadeSlideIn(
            offset: 14,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: answerCard, borderRadius: BorderRadius.circular(20)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.checklist_rounded, color: onAnswer),
                      const SizedBox(width: 8),
                      Text('Éléments de réponse attendus', style: theme.textTheme.titleMedium?.copyWith(color: onAnswer)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  for (final k in _q.keyPoints)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(top: 9, right: 10),
                            decoration: BoxDecoration(color: onAnswer, shape: BoxShape.circle),
                          ),
                          Expanded(child: Text(k, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5, fontSize: 15, color: onAnswer))),
                        ],
                      ),
                    ),
                  const SizedBox(height: 4),
                  Text(
                    'Indicatif : ces éléments ne figurent pas dans le cours et ont été rédigés pour cette application. '
                    'Une autre formulation correcte est acceptable.',
                    style: theme.textTheme.bodySmall?.copyWith(color: onAnswer.withValues(alpha: 0.78)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(child: Text('Ma note', style: theme.textTheme.titleMedium)),
              Text(grade == null ? '— / 10' : '$grade / 10', style: theme.textTheme.titleLarge),
            ],
          ),
          Slider(
            value: (grade ?? 0).toDouble(),
            min: 0,
            max: 10,
            divisions: 10,
            label: '${grade ?? 0}',
            onChanged: (v) => setState(() => _grades[_i] = v.round()),
          ),
          Text(
            grade == null ? 'Déplace le curseur pour t’auto-évaluer.' : 'Sois exigeant : compte seulement les éléments que tu avais cités.',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ],
    );
  }
}

class _FullResult extends StatelessWidget {
  const _FullResult({required this.module, required this.a, required this.b, required this.c});

  final int module;
  final int a;
  final int b;
  final int c;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final total = a + b + c;
    final pass = total >= QuizController.passPct;

    Widget row(String label, int v, int max) => Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(child: Text(label, style: theme.textTheme.titleMedium)),
                  Text('$v / $max', style: theme.textTheme.titleMedium),
                ],
              ),
              const SizedBox(height: 6),
              TweenAnimationBuilder<double>(
                tween: Tween(end: max == 0 ? 0 : v / max),
                duration: const Duration(milliseconds: 800),
                curve: Curves.easeOutCubic,
                builder: (_, x, _) => AppProgressBar(value: x, height: 8),
              ),
            ],
          ),
        );

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        Center(
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: total / 100),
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
                      Text('${(v * 100).round()}', style: theme.textTheme.displayMedium),
                      Text('/ 100', style: theme.textTheme.bodyMedium),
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
              Text(pass ? 'Module validé !' : 'Module à consolider',
                  style: theme.textTheme.headlineMedium, textAlign: TextAlign.center),
              const SizedBox(height: 6),
              Text('Seuil de validation : ${QuizController.passPct}/100 · score enregistré',
                  style: theme.textTheme.bodyMedium, textAlign: TextAlign.center),
            ],
          ),
        ),
        const SizedBox(height: 24),
        FadeSlideIn(
          delay: const Duration(milliseconds: 450),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(24)),
            child: Column(
              children: [
                row('Partie A · QCM', a, 40),
                row('Partie B · Questions', b, 30),
                row('Partie C · Mini-cas', c, 30),
                Text('Les parties B et C sont auto-évaluées : ta note dépend de ton exigence.',
                    style: theme.textTheme.bodySmall),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        FilledButton(onPressed: () {
            Get.back<void>();
            OpenEvalPage.startFull(module);
          },
          child: const Text('Recommencer')),
        const SizedBox(height: 10),
        TextButton(onPressed: Get.back, child: const Text('Terminer')),
      ],
    );
  }
}
