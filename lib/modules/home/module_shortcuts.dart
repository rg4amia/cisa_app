import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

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
                        return Material(
                          color: theme.colorScheme.surfaceContainerHighest,
                          borderRadius: BorderRadius.circular(28),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(28),
                            onTap: () => widget.onOpen(module),
                            child: Padding(
                              padding: const EdgeInsets.all(18),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 42,
                                        height: 42,
                                        alignment: Alignment.center,
                                        decoration: BoxDecoration(color: domain.color, shape: BoxShape.circle),
                                        child: Text('${module.module}', style: theme.textTheme.titleMedium),
                                      ),
                                      const Spacer(),
                                      if (done) Icon(Icons.check_circle_rounded, color: theme.colorScheme.primary),
                                    ],
                                  ),
                                  const Spacer(),
                                  Text(
                                    module.title,
                                    maxLines: 3,
                                    overflow: TextOverflow.ellipsis,
                                    style: theme.textTheme.titleSmall?.copyWith(height: 1.25),
                                  ),
                                  const SizedBox(height: 6),
                                  Text('Semaine ${module.week} · ${domain.short}', style: theme.textTheme.bodySmall),
                                ],
                              ),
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
