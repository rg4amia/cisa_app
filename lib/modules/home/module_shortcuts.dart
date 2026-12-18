import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../modules/cisa_domains.dart';
import '../modules/cisa_modules.dart';
import '../progress/progress_controller.dart';

/// Compact 2-column grid of modules; each tile opens its module directly.
class ModuleShortcuts extends StatelessWidget {
  const ModuleShortcuts({super.key, required this.modules, required this.onOpen});

  final List<CisaModuleContent> modules;
  final ValueChanged<CisaModuleContent> onOpen;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = Get.find<ProgressController>();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: modules.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        mainAxisExtent: 160,
      ),
      itemBuilder: (context, i) {
        final module = modules[i];
        final domain = CisaDomain.forModule(module.module);
        return Obx(() {
          final done = progress.isDone(module.module);
          return Material(
            color: theme.colorScheme.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(24),
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: () => onOpen(module),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: domain.color, shape: BoxShape.circle),
                          child: Text('${module.week}', style: theme.textTheme.titleMedium),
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
                      style: theme.textTheme.labelLarge?.copyWith(height: 1.25),
                    ),
                    const SizedBox(height: 4),
                    Text('Semaine ${module.week} · ${domain.short}', style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
            ),
          );
        });
      },
    );
  }
}
