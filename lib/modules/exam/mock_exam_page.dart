import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../activity/activity_controller.dart';
import '../quiz/quiz_controller.dart';
import '../quiz/quiz_models.dart';
import '../quiz/quiz_session_page.dart' show WhyWrongList;
import '../revision/srs_controller.dart';
import 'mock_exam.dart';

String _clock(Duration d) {
  final s = d.isNegative ? 0 : d.inSeconds;
  String two(int n) => n.toString().padLeft(2, '0');
  return '${s ~/ 3600}:${two(s % 3600 ~/ 60)}:${two(s % 60)}';
}

/// Full-length mock exam: no correction until the end, free navigation, flags and a countdown.
class MockExamPage extends StatefulWidget {
  const MockExamPage({super.key, required this.questions, this.duration = MockExam.duration});

  final List<QuizQuestion> questions;
  final Duration duration;

  /// Key under which the best/last percentage of the full exam is stored.
  static const resultKey = 'exam150';

  static void open() {
    final questions = MockExam.compose(Get.find<QuizController>().allQuestions);
    if (questions.isEmpty) return;
    Get.to<void>(
      () => MockExamPage(questions: questions),
      transition: Transition.downToUp,
      duration: const Duration(milliseconds: 350),
    );
  }

  @override
  State<MockExamPage> createState() => _MockExamPageState();
}

class _MockExamPageState extends State<MockExamPage> {
  late final DateTime _deadline = DateTime.now().add(widget.duration);
  late final List<int?> _answers = List.filled(widget.questions.length, null);
  final _flagged = <int>{};
  Timer? _timer;
  late Duration _left = widget.duration;
  Duration _used = Duration.zero;
  int _i = 0;
  bool _finished = false;

  List<QuizQuestion> get _qs => widget.questions;
  int get _answered => _answers.where((a) => a != null).length;
  int get _correct => [
        for (var i = 0; i < _qs.length; i++)
          if (_answers[i] == _qs[i].answer) i,
      ].length;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      final left = _deadline.difference(DateTime.now());
      if (left <= Duration.zero) {
        _finish();
      } else {
        setState(() => _left = left);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _finish() {
    if (_finished) return;
    _timer?.cancel();
    final quiz = Get.find<QuizController>();
    quiz.record(MockExamPage.resultKey, _correct, _qs.length);
    if (Get.isRegistered<ActivityController>()) {
      final activity = Get.find<ActivityController>();
      for (var i = 0; i < _qs.length; i++) {
        if (_answers[i] != null) activity.logAnswer(correct: _answers[i] == _qs[i].answer);
      }
    }
    // Misses (and unanswered questions) join the spaced-repetition deck.
    if (Get.isRegistered<SrsController>()) {
      final srs = Get.find<SrsController>();
      for (var i = 0; i < _qs.length; i++) {
        srs.record(_qs[i], correct: _answers[i] == _qs[i].answer);
      }
    }
    final left = _deadline.difference(DateTime.now());
    setState(() {
      _used = widget.duration - (left.isNegative ? Duration.zero : left);
      _left = left.isNegative ? Duration.zero : left;
      _finished = true;
    });
  }

  Future<bool> _confirm(String title, String message, String action) async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Continuer l’examen')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(action)),
        ],
      ),
    );
    return ok ?? false;
  }

  Future<void> _askFinish() async {
    final blank = _qs.length - _answered;
    final ok = await _confirm(
      'Terminer l’examen ?',
      blank == 0
          ? 'Toutes les questions ont une réponse. Tu ne pourras plus les modifier.'
          : '$blank question${blank > 1 ? 's' : ''} sans réponse compteront comme fausses. Tu ne pourras plus les modifier.',
      'Terminer',
    );
    if (ok) _finish();
  }

  Future<void> _askQuit() async {
    final ok = await _confirm(
      'Abandonner l’examen ?',
      'Ta progression dans cet examen sera perdue et aucun score ne sera enregistré.',
      'Abandonner',
    );
    if (ok) Get.back<void>();
  }

  void _openGrid() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) {
        final theme = Theme.of(ctx);
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: MediaQuery.of(ctx).size.height * 0.8),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
              shrinkWrap: true,
              children: [
                Text('$_answered / ${_qs.length} répondues · ${_flagged.length} à revoir', style: theme.textTheme.titleMedium),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (var i = 0; i < _qs.length; i++)
                      _GridCell(
                        number: i + 1,
                        answered: _answers[i] != null,
                        flagged: _flagged.contains(i),
                        current: i == _i,
                        onTap: () {
                          Navigator.pop(ctx);
                          setState(() => _i = i);
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 14),
                Text('Plein : répondue · cerclé : question en cours · drapeau : à revoir.', style: theme.textTheme.bodySmall),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    _askFinish();
                  },
                  child: const Text('Terminer l’examen'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: _finished,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _askQuit();
      },
      child: Scaffold(
        body: SafeArea(
          child: AppGridBackground(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: _finished
                    ? _ExamResult(questions: _qs, answers: _answers, used: _used)
                    : _buildQuestion(context),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final theme = Theme.of(context);
    final q = _qs[_i];
    final urgent = _left < const Duration(minutes: 10);
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Row(
            children: [
              IconButton.filledTonal(onPressed: _askQuit, icon: const Icon(Icons.close_rounded)),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.timer_rounded, size: 18, color: urgent ? context.koLine : theme.colorScheme.primary),
                        const SizedBox(width: 6),
                        Text(
                          _clock(_left),
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: urgent ? context.koLine : null,
                            fontFeatures: const [FontFeature.tabularFigures()],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    AppProgressBar(value: _answered / _qs.length, height: 8),
                  ],
                ),
              ),
              const SizedBox(width: 14),
              Text('${_i + 1}/${_qs.length}', style: theme.textTheme.titleMedium),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            key: ValueKey(_i),
            padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('QUESTION ${_i + 1}', style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6)),
                    const Spacer(),
                    TextButton.icon(
                      onPressed: () => setState(() {
                        if (!_flagged.remove(_i)) _flagged.add(_i);
                      }),
                      icon: Icon(_flagged.contains(_i) ? Icons.flag_rounded : Icons.outlined_flag_rounded),
                      label: Text(_flagged.contains(_i) ? 'À revoir' : 'Marquer'),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(q.text, style: theme.textTheme.titleLarge?.copyWith(height: 1.35)),
                const SizedBox(height: 20),
                for (var o = 0; o < q.options.length; o++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: _ExamOption(
                      letter: 'ABCD'[o],
                      text: q.options[o],
                      selected: _answers[_i] == o,
                      // Tapping the chosen option again clears it.
                      onTap: () => setState(() => _answers[_i] = _answers[_i] == o ? null : o),
                    ),
                  ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
          child: Row(
            children: [
              IconButton.filledTonal(
                tooltip: 'Question précédente',
                onPressed: _i == 0 ? null : () => setState(() => _i--),
                icon: const Icon(Icons.chevron_left_rounded),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: _openGrid,
                  icon: const Icon(Icons.grid_view_rounded),
                  label: const Text('Grille'),
                ),
              ),
              const SizedBox(width: 10),
              if (_i + 1 < _qs.length)
                IconButton.filled(
                  tooltip: 'Question suivante',
                  onPressed: () => setState(() => _i++),
                  icon: const Icon(Icons.chevron_right_rounded),
                )
              else
                FilledButton(onPressed: _askFinish, child: const Text('Terminer')),
            ],
          ),
        ),
      ],
    );
  }
}

class _GridCell extends StatelessWidget {
  const _GridCell({
    required this.number,
    required this.answered,
    required this.flagged,
    required this.current,
    required this.onTap,
  });

  final int number;
  final bool answered;
  final bool flagged;
  final bool current;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return InkWell(
      customBorder: const CircleBorder(),
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: answered ? primary : theme.colorScheme.surfaceContainerHighest,
          border: Border.all(color: current ? primary : Colors.transparent, width: 2.5),
        ),
        child: flagged
            ? Icon(Icons.flag_rounded, size: 18, color: answered ? theme.colorScheme.onPrimary : context.koLine)
            : Text(
                '$number',
                style: theme.textTheme.labelMedium?.copyWith(color: answered ? theme.colorScheme.onPrimary : null),
              ),
      ),
    );
  }
}

class _ExamOption extends StatelessWidget {
  const _ExamOption({required this.letter, required this.text, required this.selected, required this.onTap});

  final String letter;
  final String text;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primary = theme.colorScheme.primary;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: selected ? primary : Colors.transparent, width: 1.6),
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
                Container(
                  width: 32,
                  height: 32,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: selected ? primary : theme.colorScheme.surfaceContainerHighest, shape: BoxShape.circle),
                  child: Text(
                    letter,
                    style: theme.textTheme.labelLarge?.copyWith(color: selected ? theme.colorScheme.onPrimary : primary),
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
    );
  }
}

class _ExamResult extends StatefulWidget {
  const _ExamResult({required this.questions, required this.answers, required this.used});

  final List<QuizQuestion> questions;
  final List<int?> answers;
  final Duration used;

  @override
  State<_ExamResult> createState() => _ExamResultState();
}

class _ExamResultState extends State<_ExamResult> {
  bool _review = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final qs = widget.questions;
    final wrong = [
      for (var i = 0; i < qs.length; i++)
        if (widget.answers[i] != qs[i].answer) i,
    ];
    final correct = qs.length - wrong.length;
    final scaled = MockExam.scaledScore(correct, qs.length);
    final pass = MockExam.passed(correct, qs.length);
    final stats = MockExam.byDomain(qs, widget.answers);
    final weakest = ([...stats]..sort((a, b) => a.pct.compareTo(b.pct))).first;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 32),
      children: [
        Center(
          child: Column(
            children: [
              Text('$scaled', style: theme.textTheme.displayLarge?.copyWith(color: pass ? context.okLine : context.koLine)),
              Text('sur ${MockExam.maxScaled} · seuil ${MockExam.passScaled}', style: theme.textTheme.bodyMedium),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Text(
          pass ? 'Seuil atteint, bravo !' : 'Pas encore au seuil',
          style: theme.textTheme.headlineMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 6),
        Text(
          '$correct / ${qs.length} bonnes réponses (${(correct * 100 / qs.length).round()} %) · durée ${_clock(widget.used)}',
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 4),
        Text(
          'Score estimé par échelle linéaire (l’échelle officielle d’ISACA n’est pas publique). '
          'Le cours couvre 4 domaines sur 5 : le domaine 5 (protection des actifs) n’est pas testé ici.',
          style: theme.textTheme.bodySmall,
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 24),
        const AppSectionTitle(title: 'PAR DOMAINE'),
        const SizedBox(height: 12),
        for (final s in stats)
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text('${s.domain.short} · ${s.domain.name}', style: theme.textTheme.titleSmall)),
                    Text('${s.correct}/${s.total} · ${s.pct} %', style: theme.textTheme.labelLarge),
                  ],
                ),
                const SizedBox(height: 6),
                AppProgressBar(value: s.pct / 100, height: 8),
              ],
            ),
          ),
        Builder(builder: (context) {
          final card = context.tint(AppTints.blue);
          final onCard = readableOn(card);
          return AppSurfaceCard(
            color: card,
            child: Row(
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: onCard),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Point faible : ${weakest.domain.short} (${weakest.pct} %). '
                    'Les ${wrong.length} questions manquées sont ajoutées à ta révision espacée.',
                    style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.9)),
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 20),
        if (wrong.isNotEmpty)
          OutlinedButton.icon(
            onPressed: () => setState(() => _review = !_review),
            icon: Icon(_review ? Icons.expand_less_rounded : Icons.fact_check_outlined),
            label: Text(_review ? 'Masquer la correction' : 'Voir la correction (${wrong.length})'),
          ),
        const SizedBox(height: 10),
        FilledButton(onPressed: Get.back, child: const Text('Terminer')),
        if (_review) ...[
          const SizedBox(height: 20),
          for (final i in wrong) _Mistake(number: i + 1, q: qs[i], given: widget.answers[i]),
        ],
      ],
    );
  }
}

class _Mistake extends StatelessWidget {
  const _Mistake({required this.number, required this.q, required this.given});

  final int number;
  final QuizQuestion q;
  final int? given;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: theme.colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(20)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('QUESTION $number · MODULE ${q.module}', style: theme.textTheme.labelMedium),
          const SizedBox(height: 6),
          Text(q.text, style: theme.textTheme.titleMedium?.copyWith(height: 1.35)),
          const SizedBox(height: 10),
          Text(
            given == null ? 'Sans réponse' : 'Ta réponse : ${'ABCD'[given!]}. ${q.options[given!]}',
            style: theme.textTheme.bodyMedium?.copyWith(color: context.koLine, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Bonne réponse : ${'ABCD'[q.answer]}. ${q.options[q.answer]}',
            style: theme.textTheme.bodyMedium?.copyWith(color: context.okLine, fontWeight: FontWeight.w700),
          ),
          if (q.explanation.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(q.explanation, style: theme.textTheme.bodyMedium?.copyWith(height: 1.45)),
          ],
          WhyWrongList(question: q, picked: given),
        ],
      ),
    );
  }
}
