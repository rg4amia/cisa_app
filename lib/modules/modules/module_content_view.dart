import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../progress/progress_controller.dart';
import 'module_annotations.dart';

/// Loads the course of a module (docs-rag) and renders it as collapsible,
/// numbered sections tuned for reading.
class ModuleContentView extends StatefulWidget {
  const ModuleContentView({
    super.key,
    required this.module,
    required this.accent,
  });

  final int module;
  final Color accent;

  @override
  State<ModuleContentView> createState() => _ModuleContentViewState();
}

/// One course section (an h2 of the docs-rag JSON) with its blocks.
class CourseStep {
  CourseStep(this.title);
  final String title;
  final List<Map<String, dynamic>> blocks = [];
}

class _Group {
  _Group(this.title);
  final String? title;
  final List<Map<String, dynamic>> blocks = [];
}

String _plain(List<dynamic> segs) =>
    segs.map((s) => (s as List)[0] as String).join();

/// Loads and splits the course of [module] into sections.
Future<List<CourseStep>> loadCourseSteps(int module) => rootBundle
    .loadString('assets/modules/module_$module.json')
    .then((raw) => _parseCourse(jsonDecode(raw) as List<dynamic>));

List<CourseStep> _parseCourse(List<dynamic> blocks) {
  final out = <CourseStep>[];
  for (final raw in blocks) {
    final b = raw as Map<String, dynamic>;
    if (b['t'] == 'h2') {
      out.add(
        CourseStep(
          _plain(b['s'] as List).replaceFirst(RegExp(r'^\d+\.\s*'), ''),
        ),
      );
    } else {
      if (out.isEmpty) out.add(CourseStep(''));
      out.last.blocks.add(b);
    }
  }
  return out;
}

/// Renders the blocks of one [CourseStep] (no card, meant for a stepper page).
class CourseStepBody extends StatelessWidget {
  const CourseStepBody({
    super.key,
    required this.step,
    required this.module,
    required this.index,
  });

  final CourseStep step;
  final int module;
  final int index;

  @override
  Widget build(BuildContext context) =>
      _SectionBody(blocks: step.blocks, module: module, sectionIndex: index);
}

class _ModuleContentViewState extends State<ModuleContentView> {
  late final Future<List<CourseStep>> _future = loadCourseSteps(widget.module);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<CourseStep>>(
      future: _future,
      builder: (context, snap) {
        if (snap.hasError) return const Text('Contenu du cours indisponible.');
        if (!snap.hasData) {
          return const Padding(
            padding: EdgeInsets.all(24),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        final secs = snap.data!;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (var i = 0; i < secs.length; i++)
              FadeSlideIn(
                delay: Duration(milliseconds: 70 * i),
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Obx(() {
                    final completed = Get.find<ProgressController>().isDone(
                      widget.module,
                    );
                    return CourseSection(
                      number: i + 1,
                      title: secs[i].title,
                      accent: widget.accent,
                      completed: completed,
                      child: _SectionBody(
                        blocks: secs[i].blocks,
                        module: widget.module,
                        sectionIndex: i,
                      ),
                    );
                  }),
                ),
              ),
          ],
        );
      },
    );
  }
}

/// Collapsible step card with a numbered badge; the body animates open/closed.
class CourseSection extends StatefulWidget {
  const CourseSection({
    super.key,
    required this.title,
    required this.child,
    required this.accent,
    this.number,
    this.icon,
    this.initiallyExpanded = false,
    this.completed = false,
  });

  final String title;
  final Widget child;
  final Color accent;
  final int? number;
  final IconData? icon;
  final bool initiallyExpanded;
  final bool completed;

  @override
  State<CourseSection> createState() => _CourseSectionState();
}

class _CourseSectionState extends State<CourseSection> {
  late bool _open = widget.initiallyExpanded;

  void _toggle() {
    setState(() => _open = !_open);
    if (_open) {
      final ctx = context;
      Future<void>.delayed(const Duration(milliseconds: 120), () {
        if (mounted && ctx.mounted) {
          Scrollable.ensureVisible(
            ctx,
            duration: const Duration(milliseconds: 350),
            curve: Curves.easeOutCubic,
            alignment: 0.04,
          );
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isStep = widget.number != null;
    final isDone = widget.completed;
    final doneColor = context.okLine;
    final accent = context.tint(widget.accent);
    final indicatorColor = isDone
        ? doneColor.withValues(alpha: _open ? 0.28 : 0.18)
        : accent.withValues(alpha: _open ? 0.45 : 0.28);
    final lineColor = isDone
        ? doneColor.withValues(alpha: _open ? 0.38 : 0.22)
        : theme.colorScheme.outlineVariant.withValues(
            alpha: _open ? 0.2 : 0.42,
          );
    return Padding(
      padding: const EdgeInsets.only(left: 12),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (isStep)
            Positioned(
              left: 35,
              top: 0,
              bottom: 0,
              child: Container(width: 2, color: lineColor),
            ),
          AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: _open
                  ? theme.colorScheme.surface
                  : theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: _open ? theme.colorScheme.outline : Colors.transparent,
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(24),
                  onTap: _toggle,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 16,
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 44,
                          height: 44,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: indicatorColor,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: isDone ? doneColor : accent,
                              width: 1.5,
                            ),
                          ),
                          child: widget.icon != null
                              ? Icon(
                                  widget.icon,
                                  size: 20,
                                  color: isDone
                                      ? doneColor
                                      : theme.colorScheme.primary,
                                )
                              : Text(
                                  widget.number == null
                                      ? '•'
                                      : '${widget.number}',
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    color: isDone ? doneColor : null,
                                  ),
                                ),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Text(
                            widget.title,
                            style: theme.textTheme.titleMedium?.copyWith(
                              height: 1.25,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        AnimatedRotation(
                          turns: _open ? 0.5 : 0,
                          duration: const Duration(milliseconds: 250),
                          child: Icon(
                            Icons.expand_more_rounded,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: _open
                      ? Padding(
                          padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
                          child: widget.child,
                        )
                      : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Callout {
  const _Callout(this.icon, this.color);
  final IconData icon;
  final Color color;
}

class _SectionBody extends StatelessWidget {
  const _SectionBody({
    required this.blocks,
    required this.module,
    required this.sectionIndex,
  });

  final List<Map<String, dynamic>> blocks;
  final int module;
  final int sectionIndex;

  static const _why = _Callout(Icons.lightbulb_outline_rounded, AppTints.blue);
  static const _key = _Callout(Icons.push_pin_outlined, AppTints.green);
  static const _trap = _Callout(Icons.warning_amber_rounded, Color(0xFFF3CFC6));
  static const _vocab = _Callout(Icons.translate_rounded, AppTints.mint);

  _Callout? _callout(String t) {
    final l = t.toLowerCase();
    if (l.startsWith('pourquoi')) return _why;
    if (l.startsWith('à retenir')) return _key;
    if (l.startsWith('pièges')) return _trap;
    if (l.startsWith('vocabulaire')) return _vocab;
    return null;
  }

  bool _isAnswers(String t) {
    final l = t.toLowerCase();
    return l.startsWith('corrigé') || l.startsWith('grille de réponses');
  }

  @override
  Widget build(BuildContext context) {
    final groups = <_Group>[];
    for (final b in blocks) {
      if (b['t'] == 'h3') {
        groups.add(_Group(_plain(b['s'] as List)));
      } else {
        if (groups.isEmpty) groups.add(_Group(null));
        groups.last.blocks.add(b);
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < groups.length; i++) _group(context, groups[i], i),
      ],
    );
  }

  Widget _group(BuildContext context, _Group g, int groupIndex) {
    final theme = Theme.of(context);
    final title = g.title;
    final children = [
      for (var i = 0; i < g.blocks.length; i++)
        _block(context, g.blocks[i], 'course:$sectionIndex:$groupIndex:$i'),
    ];
    if (title == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      );
    }

    final callout = _callout(title);
    if (callout != null) {
      final fill = context.isDark
          ? context.tint(callout.color)
          : callout.color.withValues(alpha: 0.5);
      final onFill = context.isDark ? readableOn(fill) : null;
      return Container(
        width: double.infinity,
        margin: const EdgeInsets.only(top: 14, bottom: 6),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 8),
        decoration: BoxDecoration(
          color: fill,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  callout.icon,
                  size: 20,
                  color: onFill ?? theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    style: theme.textTheme.titleMedium?.copyWith(color: onFill),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            ...children,
          ],
        ),
      );
    }

    if (_isAnswers(title)) {
      return Padding(
        padding: const EdgeInsets.only(top: 14, bottom: 6),
        child: _Reveal(title: title, children: children),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 20, bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 4,
                height: 22,
                margin: const EdgeInsets.only(right: 10, top: 1),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(height: 1.3),
                ),
              ),
            ],
          ),
        ),
        ...children,
      ],
    );
  }

  List<TextSpan> _spans(List<dynamic> segs) => [
    for (final s in segs)
      TextSpan(
        text: (s as List)[0] as String,
        style: s[1] == true
            ? const TextStyle(fontWeight: FontWeight.w800)
            : null,
      ),
  ];

  Widget _block(BuildContext context, Map<String, dynamic> b, String anchor) {
    final theme = Theme.of(context);
    final body = theme.textTheme.bodyLarge?.copyWith(height: 1.6);
    switch (b['t']) {
      case 'li':
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 7,
                height: 7,
                margin: const EdgeInsets.only(top: 11, right: 12, left: 2),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  shape: BoxShape.circle,
                ),
              ),
              Expanded(
                child: AnnotatableText(
                  module: module,
                  anchor: anchor,
                  text: TextSpan(children: _spans(b['s'] as List)),
                  style: body,
                ),
              ),
            ],
          ),
        );
      case 'table':
        return _CourseTable(
          rows: (b['rows'] as List)
              .map((r) => (r as List).cast<String>())
              .toList(),
        );
      default:
        final segs = b['s'] as List;
        final isQuestion =
            (segs.first as List)[1] == true &&
            RegExp(r'^Q\d+\.').hasMatch(_plain(segs));
        final text = AnnotatableText(
          module: module,
          anchor: anchor,
          text: TextSpan(children: _spans(segs)),
          style: body,
        );
        if (isQuestion) {
          return Container(
            width: double.infinity,
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: theme.colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(16),
            ),
            child: text,
          );
        }
        return Padding(padding: const EdgeInsets.only(bottom: 12), child: text);
    }
  }
}

/// Answers hidden by default so the learner can try before looking.
class _Reveal extends StatefulWidget {
  const _Reveal({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  State<_Reveal> createState() => _RevealState();
}

class _RevealState extends State<_Reveal> {
  bool _shown = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(20),
            onTap: () => setState(() => _shown = !_shown),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(
                      _shown
                          ? Icons.visibility_rounded
                          : Icons.visibility_off_outlined,
                      key: ValueKey(_shown),
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(widget.title, style: theme.textTheme.titleMedium),
                        Text(
                          _shown
                              ? 'Appuie pour masquer'
                              : 'Appuie pour afficher',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: _shown
                ? Padding(
                    padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: widget.children,
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),
        ],
      ),
    );
  }
}

class _CourseTable extends StatelessWidget {
  const _CourseTable({required this.rows});

  final List<List<String>> rows;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (rows.isEmpty) return const SizedBox.shrink();
    final cols = rows.map((r) => r.length).reduce((a, b) => a > b ? a : b);
    final wide = cols > 2;

    final table = Table(
      defaultColumnWidth: wide
          ? const FixedColumnWidth(190)
          : const FlexColumnWidth(),
      border: TableBorder.symmetric(
        inside: BorderSide(color: theme.colorScheme.outline),
      ),
      children: [
        for (var i = 0; i < rows.length; i++)
          TableRow(
            decoration: BoxDecoration(
              color: i == 0
                  ? context.tint(AppTints.blue)
                  : (i.isOdd
                        ? theme.colorScheme.surface
                        : theme.colorScheme.surfaceContainerHighest.withValues(
                            alpha: 0.6,
                          )),
            ),
            children: [
              for (var c = 0; c < cols; c++)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 11,
                  ),
                  child: Text(
                    c < rows[i].length ? rows[i][c] : '',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      height: 1.45,
                      color: theme.colorScheme.onSurface,
                      fontWeight: (i == 0 || c == 0)
                          ? FontWeight.w700
                          : FontWeight.w400,
                    ),
                  ),
                ),
            ],
          ),
      ],
    );

    return Padding(
      padding: const EdgeInsets.only(top: 4, bottom: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (wide)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Row(
                children: [
                  Icon(
                    Icons.swipe_rounded,
                    size: 15,
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Faites glisser le tableau pour voir toutes les colonnes',
                      style: theme.textTheme.labelSmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.colorScheme.outline),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: wide
                  ? SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: table,
                    )
                  : table,
            ),
          ),
        ],
      ),
    );
  }
}
