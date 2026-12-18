import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../modules/cisa_domains.dart';
import '../modules/cisa_modules.dart';
import '../progress/progress_controller.dart';

/// Horizontal snapping carousel of modules; each card opens its module directly.
class ModuleShortcuts extends StatefulWidget {
  const ModuleShortcuts({super.key, required this.modules, required this.onOpen});

  final List<CisaModuleContent> modules;
  final ValueChanged<CisaModuleContent> onOpen;

  @override
  State<ModuleShortcuts> createState() => _ModuleShortcutsState();
}

class _ModuleShortcutsState extends State<ModuleShortcuts> {
  static const _cardHeight = 190.0;
  static String imageFor(CisaModuleContent module) => moduleImageUrl(module);

  late final PageController _controller;
  int _current = 0;

  @override
  void initState() {
    super.initState();
    // Start on the next module to study so the carousel opens where the user left off.
    final next = Get.find<ProgressController>().nextModule;
    final start = next == null ? 0 : widget.modules.indexWhere((m) => m.module == next).clamp(0, widget.modules.length - 1);
    _current = start;
    _controller = PageController(viewportFraction: 0.78, initialPage: start);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final modules = widget.modules;
    final progress = Get.find<ProgressController>();

    return Column(
      children: [
        // Bleed to the screen edges: parent list has 20px horizontal padding.
        SizedBox(
          height: _cardHeight,
          child: OverflowBox(
            maxWidth: MediaQuery.sizeOf(context).width,
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width,
              child: PageView.builder(
                controller: _controller,
                padEnds: false,
                physics: const BouncingScrollPhysics(),
                clipBehavior: Clip.none,
                itemCount: modules.length,
                onPageChanged: (i) {
                  HapticFeedback.selectionClick();
                  setState(() => _current = i);
                },
                itemBuilder: (context, i) {
                  final module = modules[i];
                  final domain = CisaDomain.forModule(module.module);
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      var page = _current.toDouble();
                      if (_controller.hasClients && _controller.position.haveDimensions) page = _controller.page ?? page;
                      final t = (1 - (page - i).abs()).clamp(0.0, 1.0);
                      return Transform.scale(
                        scale: 0.92 + 0.08 * t,
                        child: Opacity(opacity: 0.7 + 0.3 * t, child: child),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.only(left: i == 0 ? 20 : 0, right: 12),
                      child: Obx(() {
                        final done = progress.isDone(module.module);
                        return AppSurfaceCard(
                          radius: 28,
                          padding: EdgeInsets.zero,
                          color: theme.colorScheme.surfaceContainerHighest,
                          onTap: () => widget.onOpen(module),
                          child: SizedBox(
                            width: 278,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: ClipRRect(
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
                                    child: Stack(
                                      fit: StackFit.expand,
                                      children: [
                                        CachedNetworkImage(
 imageUrl: imageFor(module),
 placeholder: (context, url) => ColoredBox(color: Theme.of(context).colorScheme.surfaceContainerHighest),
                                          fit: BoxFit.cover,
                                          errorWidget: (context, error, stackTrace) => Container(
                                            color: theme.colorScheme.surfaceContainerHighest,
                                            alignment: Alignment.center,
                                            child: Icon(
                                              Icons.image_not_supported_rounded,
                                              color: theme.colorScheme.onSurfaceVariant,
                                              size: 40,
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
                                          left: 16,
                                          top: 16,
                                          child: Container(
                                            width: 46,
                                            height: 46,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: Colors.black.withValues(alpha: 0.58),
                                              shape: BoxShape.circle,
                                            ),
                                            child: Text(
                                              '${module.module}',
                                              style: theme.textTheme.titleMedium?.copyWith(
                                                color: Colors.white,
                                                shadows: const [Shadow(color: Colors.black54, blurRadius: 8, offset: Offset(0, 1))],
                                              ),
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          right: 14,
                                          top: 14,
                                          child: AnimatedOpacity(
                                            opacity: done ? 1 : 0,
                                            duration: const Duration(milliseconds: 200),
                                            child: Icon(
                                              Icons.check_circle_rounded,
                                              color: theme.colorScheme.secondary,
                                              size: 28,
                                            ),
                                          ),
                                        ),
                                        Positioned(
                                          left: 16,
                                          right: 16,
                                          bottom: 14,
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                'Semaine ${module.week} · ${domain.short}',
                                                style: theme.textTheme.labelMedium?.copyWith(
                                                  color: Colors.white,
                                                shadows: const [Shadow(color: Colors.black87, blurRadius: 10, offset: Offset(0, 1))],
                                                  fontWeight: FontWeight.w700,
                                                ),
                                              ),
                                              const SizedBox(height: 4),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                                decoration: BoxDecoration(
                                                  color: Colors.white.withValues(alpha: 0.16),
                                                  borderRadius: BorderRadius.circular(999),
                                                ),
                                                child: Text(
                                                  done ? 'Module terminé' : 'À travailler',
                                                  style: theme.textTheme.labelSmall?.copyWith(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w700,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        module.title,
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.titleSmall?.copyWith(height: 1.25),
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        module.summary,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: theme.textTheme.bodySmall?.copyWith(
                                          color: theme.colorScheme.onSurfaceVariant,
                                          height: 1.35,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }),
                    ),
                  );
                },
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        Text('${_current + 1} / ${modules.length}', style: theme.textTheme.labelMedium),
      ],
    );
  }
}
