import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show HapticFeedback;
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

import '../../services/azure_speech_service.dart';
import '../../widgets/app_components.dart';
import '../progress/progress_controller.dart';
import '../quiz/open_eval_page.dart';
import '../quiz/quiz_controller.dart';
import '../quiz/quiz_session_page.dart';
import 'cisa_domains.dart';
import 'cisa_tags.dart';
import 'cisa_modules.dart';
import 'module_content_view.dart';
import 'module_annotations.dart';

/// One page of the stepper.
class _Step {
  const _Step(this.title, this.icon, this.builder);
  final String title;
  final IconData icon;
  final Widget Function(BuildContext) builder;
}

class ModuleDetailPage extends StatefulWidget {
  const ModuleDetailPage({super.key, required this.module});

  final CisaModuleContent module;

  /// Opens a module with a slide + fade transition.
  static void open(CisaModuleContent module) {
    Get.to<void>(
      () => ModuleDetailPage(module: module),
      transition: Transition.rightToLeftWithFade,
      duration: const Duration(milliseconds: 350),
    );
  }

  @override
  State<ModuleDetailPage> createState() => _ModuleDetailPageState();
}

class _ModuleDetailPageState extends State<ModuleDetailPage>
    with WidgetsBindingObserver {
  double _scale = 1.0;
  int _index = 0;
  // Created lazily on first build, once the saved step is known.
  late final _pageController = PageController(initialPage: _index);
  late final Future<List<CourseStep>> _course = _loadCourse();

  // Reading position (step + scroll offset), persisted per module.
  bool _resumeLoaded = false;
  int _resumeIndex = -1;
  double _resumeOffset = 0;
  final Map<int, double> _offsets = {};
  Timer? _saveTimer;

  String get _resumeKey => 'module_resume_${widget.module.module}';

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WakelockPlus.enable();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _saveResume();
    WakelockPlus.disable();
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.resumed) _saveResume();
  }

  Future<List<CourseStep>> _loadCourse() async {
    final course = await loadCourseSteps(widget.module.module);
    try {
      final prefs = await SharedPreferences.getInstance();
      final total = course.length + 4;
      final saved = prefs.getInt('$_resumeKey.index') ?? 0;
      if (saved > 0 && saved < total) {
        _index = saved;
        _resumeIndex = saved;
        _resumeOffset = prefs.getDouble('$_resumeKey.offset') ?? 0;
        _offsets[saved] = _resumeOffset;
      }
    } catch (_) {
      // No saved position: start from the beginning.
    }
    _resumeLoaded = true;
    return course;
  }

  void _onStepScroll(int page, double offset) {
    _offsets[page] = offset;
    if (page == _index) _scheduleSave();
  }

  void _scheduleSave() {
    _saveTimer?.cancel();
    _saveTimer = Timer(const Duration(milliseconds: 600), _saveResume);
  }

  Future<void> _saveResume() async {
    _saveTimer?.cancel();
    // Never overwrite a saved position before it has been read.
    if (!_resumeLoaded) return;
    final index = _index;
    final offset = _offsets[index] ?? 0;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('$_resumeKey.index', index);
      await prefs.setDouble('$_resumeKey.offset', offset);
    } catch (_) {
      // Local storage unavailable: position is simply not remembered.
    }
  }

  void _zoom(double delta) {
    final next = (_scale + delta).clamp(0.9, 1.4);
    if (next == _scale) return;
    HapticFeedback.selectionClick();
    setState(() => _scale = next);
  }

  void _go(int i) {
    if (i < 0 || !_pageController.hasClients) return;
    HapticFeedback.selectionClick();
    _pageController.animateToPage(
      i,
      duration: const Duration(milliseconds: 320),
      curve: Curves.easeOutCubic,
    );
  }

  Future<void> _toggleAudio(List<CourseStep> course, CisaDomain domain) async {
    final text = _audioText(course, domain);
    if (text.isEmpty) return;
    try {
      await AzureSpeechService.instance.toggleSpeak(
        text: text,
        label: 'module-${widget.module.module}',
      );
      if (mounted) setState(() {});
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Audio indisponible: $error')),
      );
    }
  }

  String _audioText(List<CourseStep> course, CisaDomain domain) {
    final step = _currentAudioStep(course, domain);
    return step?.$2.trim() ?? '';
  }

  (String, String)? _currentAudioStep(List<CourseStep> course, CisaDomain domain) {
    final module = widget.module;
    final steps = [
      ('Présentation', 'Module ${module.module} : ${module.title}. ${domain.short}. ${domain.name}. ${module.summary}'),
      ('Objectifs', 'Objectifs du module ${module.module}. ${module.goals.join('. ')}.'),
      ('Points clés et résumé', 'Points clés du module ${module.module}. ${module.keyPoints.join('. ')}. Résumé : ${module.summary}'),
      for (final step in course)
        (step.title.isEmpty ? 'Cours' : step.title, _courseToSpeech(step)),
      ('Conclusion', 'Fin du module ${module.module}. Relis les points clés et passe au quiz quand tu es prêt.'),
    ];
    if (_index < 0 || _index >= steps.length) return null;
    return steps[_index];
  }

  String _courseToSpeech(CourseStep step) {
    final parts = <String>[if (step.title.isNotEmpty) step.title];
    for (final block in step.blocks) {
      switch (block['t']) {
        case 'li':
          parts.add(_inlineToSpeech(block['s'] as List));
          break;
        case 'table':
          final rows = (block['rows'] as List)
              .map((r) => (r as List).cast<String>())
              .toList();
          for (final row in rows) {
            parts.add(row.join(', '));
          }
          break;
        default:
          final segs = block['s'] as List;
          parts.add(_inlineToSpeech(segs));
          break;
      }
    }
    return parts.join('. ');
  }

  String _inlineToSpeech(List<dynamic> segs) {
    return segs.map((s) => (s as List)[0] as String).join().replaceAll(RegExp(r'\s+'), ' ');
  }

  List<_Step> _steps(List<CourseStep> course, CisaDomain domain) {
    final module = widget.module;
    return [
      _Step(
        'Présentation',
        Icons.home_rounded,
        (c) => _Hero(
          module: module,
          domain: domain,
          steps: course.length + 4,
          onStart: () => _go(1),
        ),
      ),
      _Step(
        'Objectifs',
        Icons.flag_rounded,
        (c) => _Overview(module: module, part: 0),
      ),
      _Step(
        'Points clés et résumé',
        Icons.key_rounded,
        (c) => _Overview(module: module, part: 1),
      ),
      for (var i = 0; i < course.length; i++)
        _Step(
          course[i].title.isEmpty ? 'Cours' : course[i].title,
          Icons.menu_book_rounded,
          (c) =>
              CourseStepBody(step: course[i], module: module.module, index: i),
        ),
      _Step(
        'Conclusion',
        Icons.emoji_events_rounded,
        (c) => _Finish(module: module.module),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final module = widget.module;
    final domain = CisaDomain.forModule(module.module);

    return PopScope(
      canPop: _index == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && _index > 0) _go(_index - 1);
      },
      child: Scaffold(
        body: SafeArea(
          child: AppGridBackground(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 760),
                child: FutureBuilder<List<CourseStep>>(
                  future: _course,
                  builder: (context, snap) {
                    if (snap.hasError) {
                      return const Center(
                        child: Text('Contenu du cours indisponible.'),
                      );
                    }
                    if (!snap.hasData) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    final steps = _steps(snap.data!, domain);
                    final last = steps.length - 1;
                    return Column(
                      children: [
                        _TopBar(
                          index: _index,
                          total: steps.length,
                          accent: domain.color,
                          title: steps[_index].title,
                          scale: _scale,
                          onZoom: _zoom,
                          isSpeaking: AzureSpeechService.instance.isSpeaking,
                          onAudio: () => _toggleAudio(snap.data!, domain),
                        ),
                        Expanded(
                          child: MediaQuery(
                            data: MediaQuery.of(
                              context,
                            ).copyWith(textScaler: TextScaler.linear(_scale)),
                            child: PageView.builder(
                              controller: _pageController,
                              itemCount: steps.length,
                              onPageChanged: (i) {
                                // The restored offset only applies to the
                                // first display of the resumed step.
                                _resumeIndex = -1;
                                setState(() => _index = i);
                                _scheduleSave();
                              },
                              itemBuilder: (context, i) => _StepPage(
                                key: PageStorageKey('step-$i'),
                                step: steps[i],
                                showHeader: i != 0 && i != last,
                                number: i,
                                initialOffset:
                                    i == _resumeIndex ? _resumeOffset : 0,
                                onScroll: (o) => _onStepScroll(i, o),
                              ),
                            ),
                          ),
                        ),
                        _BottomNav(
                          index: _index,
                          last: last,
                          steps: steps,
                          onGo: _go,
                          onBack: Get.back,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.index,
    required this.total,
    required this.accent,
    required this.title,
    required this.scale,
    required this.onZoom,
    required this.isSpeaking,
    required this.onAudio,
  });

  final int index;
  final int total;
  final Color accent;
  final String title;
  final double scale;
  final void Function(double) onZoom;
  final bool isSpeaking;
  final VoidCallback onAudio;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Column(
        children: [
          Row(
            children: [
              IconButton.filledTonal(
                visualDensity: VisualDensity.compact,
                onPressed: Get.back,
                icon: const Icon(Icons.close_rounded),
                tooltip: 'Quitter le module',
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Étape ${index + 1} sur $total',
                      style: theme.textTheme.labelMedium,
                    ),
                    const SizedBox(height: 4),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(99),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(end: (index + 1) / total),
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOutCubic,
                        builder: (context, v, _) => LinearProgressIndicator(
                          value: v,
                          minHeight: 5,
                          color: accent,
                          backgroundColor: accent.withValues(alpha: 0.18),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: theme.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              _TopBarAction(
                icon: isSpeaking ? Icons.stop_rounded : Icons.volume_up_rounded,
                tooltip: isSpeaking ? 'Arrêter l’audio' : 'Lire cette étape',
                onTap: onAudio,
                active: isSpeaking,
              ),
              const SizedBox(width: 6),
              _ZoomButton(
                icon: Icons.text_decrease_rounded,
                onTap: () => onZoom(-0.1),
                enabled: scale > 0.95,
                label: 'Réduire le texte',
              ),
              const SizedBox(width: 6),
              _ZoomButton(
                icon: Icons.text_increase_rounded,
                onTap: () => onZoom(0.1),
                enabled: scale < 1.35,
                label: 'Agrandir le texte',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _TopBarAction extends StatelessWidget {
  const _TopBarAction({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    required this.active,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;
  final bool active;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return IconButton.filledTonal(
      visualDensity: VisualDensity.compact,
      onPressed: onTap,
      tooltip: tooltip,
      icon: Icon(icon, color: active ? theme.colorScheme.primary : null),
    );
  }
}

class _StepPage extends StatefulWidget {
  const _StepPage({
    super.key,
    required this.step,
    required this.showHeader,
    required this.number,
    this.initialOffset = 0,
    this.onScroll,
  });

  final _Step step;
  final bool showHeader;
  final int number;
  final double initialOffset;
  final ValueChanged<double>? onScroll;

  @override
  State<_StepPage> createState() => _StepPageState();
}

class _StepPageState extends State<_StepPage> {
  late final ScrollController _controller = ScrollController(
    initialScrollOffset: widget.initialOffset,
  );
  double? _lastRestore;

  @override
  void initState() {
    super.initState();
    _controller.addListener(() => widget.onScroll?.call(_controller.offset));
    if (widget.initialOffset > 0) _restore(0);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  /// Content (images, fonts) may still be laying out on the first frame, so
  /// the saved offset can be clamped. Retry briefly until it is reachable,
  /// and stop as soon as the user scrolls by themselves.
  void _restore(int attempt) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted || !_controller.hasClients) return;
      final pos = _controller.position;
      if (_lastRestore != null && (pos.pixels - _lastRestore!).abs() > 1) {
        return;
      }
      final target = widget.initialOffset.clamp(0.0, pos.maxScrollExtent);
      if ((pos.pixels - target).abs() > 1) pos.jumpTo(target);
      _lastRestore = target;
      if (target < widget.initialOffset && attempt < 20) {
        Future.delayed(
          const Duration(milliseconds: 100),
          () => _restore(attempt + 1),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final step = widget.step;
    final showHeader = widget.showHeader;
    return SingleChildScrollView(
      controller: _controller,
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (showHeader) ...[
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: theme.colorScheme.surfaceContainerHighest,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    step.icon,
                    size: 20,
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    step.title,
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      color: theme.colorScheme.onSurface,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ],
          step.builder(context),
        ],
      ),
    );
  }
}

class _BottomNav extends StatelessWidget {
  const _BottomNav({
    required this.index,
    required this.last,
    required this.steps,
    required this.onGo,
    required this.onBack,
  });

  final int index;
  final int last;
  final List<_Step> steps;
  final void Function(int) onGo;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isLast = index == last;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(
          top: BorderSide(color: theme.colorScheme.outlineVariant),
        ),
      ),
      child: Row(
        children: [
          if (index > 0) ...[
            IconButton.outlined(
              onPressed: () => onGo(index - 1),
              icon: const Icon(Icons.arrow_back_rounded),
              tooltip: 'Étape précédente',
              style: IconButton.styleFrom(minimumSize: const Size(48, 52)),
            ),
            const SizedBox(width: 8),
          ],
          Expanded(
            child: FilledButton(
              style: FilledButton.styleFrom(
                minimumSize: const Size(0, 52),
                padding: const EdgeInsets.symmetric(horizontal: 16),
              ),
              onPressed: isLast ? onBack : () => onGo(index + 1),
              child: isLast
                  ? const Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.check_rounded),
                        SizedBox(width: 8),
                        Text('Terminer le module'),
                      ],
                    )
                  : Row(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Suivant',
                                style: theme.textTheme.titleSmall?.copyWith(
                                  color: theme.colorScheme.onPrimary,
                                  fontWeight: FontWeight.w700,
                                  height: 1.15,
                                ),
                              ),
                              Text(
                                steps[index + 1].title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  color: theme.colorScheme.onPrimary.withValues(
                                    alpha: 0.82,
                                  ),
                                  height: 1.25,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(Icons.arrow_forward_rounded),
                      ],
                    ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Finish extends StatelessWidget {
  const _Finish({required this.module});

  final int module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = Get.find<ProgressController>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 12),
        Icon(
          Icons.emoji_events_rounded,
          size: 44,
          color: theme.colorScheme.primary,
        ),
        const SizedBox(height: 12),
        Text(
          'Cours terminé !',
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          'Testez vos connaissances puis validez le module.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 16),
        _QuizButton(module: module),
        const SizedBox(height: 10),
        Obx(() {
          final done = progress.isDone(module);
          final doneBg = context.tint(AppTints.green);
          return FilledButton.icon(
            style: FilledButton.styleFrom(
              minimumSize: const Size(0, 42),
              visualDensity: VisualDensity.compact,
              backgroundColor: done ? doneBg : null,
              foregroundColor: done ? readableOn(doneBg) : null,
            ),
            onPressed: () => progress.toggle(module),
            icon: Icon(done ? Icons.check_circle_rounded : Icons.check_rounded),
            label: Text(done ? 'Module terminé' : 'Marquer comme terminé'),
          );
        }),
      ],
    );
  }
}

class _ZoomButton extends StatelessWidget {
  const _ZoomButton({
    required this.icon,
    required this.onTap,
    required this.enabled,
    required this.label,
  });

  final IconData icon;
  final VoidCallback onTap;
  final bool enabled;
  final String label;

  @override
  Widget build(BuildContext context) {
    return IconButton.filledTonal(
      visualDensity: VisualDensity.compact,
      onPressed: enabled ? onTap : null,
      icon: Icon(icon),
      tooltip: label,
    );
  }
}

class _Hero extends StatelessWidget {
  const _Hero({
    required this.module,
    required this.domain,
    required this.steps,
    required this.onStart,
  });

  final CisaModuleContent module;
  final CisaDomain domain;
  final int steps;
  final VoidCallback onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final imageUrl = moduleImageUrl(module);

    final card = AppSurfaceCard(
      radius: 22,
      padding: EdgeInsets.zero,
      color: theme.colorScheme.surfaceContainerHighest,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 160,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  CachedNetworkImage(
                    imageUrl: imageUrl,
                    fadeInDuration: const Duration(milliseconds: 200),
                    placeholder: (context, url) => ColoredBox(
                      color: Theme.of(
                        context,
                      ).colorScheme.surfaceContainerHighest,
                    ),
                    fit: BoxFit.cover,
                    errorWidget: (context, error, stackTrace) => Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            domain.color,
                            theme.colorScheme.primary.withValues(alpha: 0.85),
                          ],
                        ),
                      ),
                    ),
                  ),
                  DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.08),
                          Colors.black.withValues(alpha: 0.34),
                          Colors.black.withValues(alpha: 0.78),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    top: 20,
                    child: Container(
                      width: 52,
                      height: 52,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.58),
                        shape: BoxShape.circle,
                      ),
                      child: Text(
                        '${module.module}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          color: Colors.white,
                          shadows: const [
                            Shadow(
                              color: Colors.black54,
                              blurRadius: 8,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 20,
                    right: 20,
                    bottom: 18,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'SEMAINE ${module.week} · MODULE ${module.module}',
                          style: theme.textTheme.labelMedium?.copyWith(
                            letterSpacing: 0.8,
                            color: Colors.white,
                            shadows: const [
                              Shadow(
                                color: Colors.black87,
                                blurRadius: 10,
                                offset: Offset(0, 1),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          module.title,
                          style: theme.textTheme.titleLarge?.copyWith(
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _Pill(
                        icon: Icons.layers_rounded,
                        label: domain.weight == null
                            ? domain.short
                            : '${domain.short} · ${domain.weight}',
                      ),
                      if (module.module > 1)
                        const _Pill(
                          icon: Icons.schedule_rounded,
                          label: '10 h',
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final t in tagsOf(module.module))
                        _Pill(label: '#$t'),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );

    final quiz = Get.find<QuizController>();
    final goals = module.goals.take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        card,
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: _StatTile(
                icon: Icons.layers_rounded,
                value: '$steps',
                label: 'étapes',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatTile(
                icon: Icons.flag_rounded,
                value: '${module.goals.length}',
                label: 'objectifs',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: _StatTile(
                icon: Icons.key_rounded,
                value: '${module.keyPoints.length}',
                label: 'points clés',
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Obx(
                () => _StatTile(
                  icon: Icons.quiz_rounded,
                  value: quiz.ready.value
                      ? '${quiz.countFor(module.module)}'
                      : '–',
                  label: 'questions',
                ),
              ),
            ),
          ],
        ),
        if (goals.isNotEmpty) ...[
          const SizedBox(height: 12),
          AppSurfaceCard(
            radius: 22,
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 6),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'CE QUE VOUS ALLEZ APPRENDRE',
                  style: theme.textTheme.labelMedium?.copyWith(
                    letterSpacing: 0.6,
                  ),
                ),
                const SizedBox(height: 10),
                for (final g in goals)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 2),
                          child: Icon(
                            Icons.check_circle_outline_rounded,
                            size: 18,
                            color: theme.colorScheme.primary,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            g,
                            maxLines: 3,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodyMedium,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ],
        const SizedBox(height: 14),
        FilledButton.icon(
          style: FilledButton.styleFrom(
            minimumSize: const Size(0, 44),
            visualDensity: VisualDensity.compact,
          ),
          onPressed: onStart,
          iconAlignment: IconAlignment.end,
          icon: const Icon(Icons.play_arrow_rounded),
          label: const Text('Commencer le module'),
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return AppSurfaceCard(
      radius: 16,
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      child: Column(
        children: [
          Icon(icon, size: 18, color: theme.colorScheme.primary),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.labelSmall,
          ),
        ],
      ),
    );
  }
}

class _Pill extends StatelessWidget {
  const _Pill({this.icon, required this.label});

  final IconData? icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bg = theme.colorScheme.surfaceContainerHighest.withValues(
      alpha: 0.88,
    );
    final onBg = readableOn(theme.colorScheme.surfaceContainerHighest);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (icon != null) ...[
            Icon(icon, size: 16, color: onBg),
            const SizedBox(width: 6),
          ],
          Text(
            label,
            style: theme.textTheme.labelMedium?.copyWith(color: onBg),
          ),
        ],
      ),
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview({required this.module, required this.part});

  final CisaModuleContent module;

  /// 0 = objectifs, 1 = points clés + résumé.
  final int part;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    Widget label(String t) => Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 10),
      child: Text(
        t,
        style: theme.textTheme.labelMedium?.copyWith(letterSpacing: 0.6),
      ),
    );
    if (part == 0) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          for (var i = 0; i < module.goals.length; i++)
            _annotatedBullet(
              context,
              module,
              module.goals[i],
              'overview:goal:$i',
            ),
        ],
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        label('POINTS CLÉS'),
        for (var i = 0; i < module.keyPoints.length; i++)
          _annotatedBullet(
            context,
            module,
            module.keyPoints[i],
            'overview:key:$i',
          ),
        label('RÉSUMÉ'),
        AnnotatableText(
          module: module.module,
          anchor: 'overview:summary',
          text: TextSpan(text: module.summary),
          style: theme.textTheme.bodyLarge?.copyWith(height: 1.6),
        ),
      ],
    );
  }
}

Widget _annotatedBullet(
  BuildContext context,
  CisaModuleContent module,
  String text,
  String anchor,
) {
  final theme = Theme.of(context);
  return Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 22,
          height: 22,
          margin: const EdgeInsets.only(top: 3),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withValues(alpha: 0.10),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.check_rounded,
            size: 14,
            color: theme.colorScheme.primary,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: AnnotatableText(
            module: module.module,
            anchor: anchor,
            text: TextSpan(text: text),
            style: theme.textTheme.bodyLarge,
          ),
        ),
      ],
    ),
  );
}

final _compactBtn = OutlinedButton.styleFrom(
  minimumSize: const Size(0, 42),
  visualDensity: VisualDensity.compact,
);

class _QuizButton extends StatelessWidget {
  const _QuizButton({required this.module});

  final int module;

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    return Obx(() {
      if (!quiz.ready.value) return const SizedBox.shrink();
      final r = quiz.resultFor(module);
      final f = quiz.fullResultFor(module);
      return Column(
        children: [
          OutlinedButton.icon(
            style: _compactBtn,
            onPressed: () => QuizSessionPage.open(
              title: 'Module $module · QCM',
              questions: quiz.questionsFor(module),
              resultKey: 'm$module',
            ),
            icon: const Icon(Icons.quiz_rounded),
            label: Text(
              r == null
                  ? 'S’entraîner : QCM (${quiz.countFor(module)} questions)'
                  : 'Refaire le QCM · meilleur ${r.best} %',
            ),
          ),
          const SizedBox(height: 8),
          OutlinedButton.icon(
            style: _compactBtn,
            onPressed: () => OpenEvalPage.startFull(module),
            icon: const Icon(Icons.assignment_turned_in_outlined),
            label: Text(
              f == null
                  ? 'Évaluation de fin de module (/100)'
                  : 'Refaire l’évaluation · meilleur ${f.best}/100',
            ),
          ),
        ],
      );
    });
  }
}
