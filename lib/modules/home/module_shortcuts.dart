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

    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: modules.length,
      separatorBuilder: (_, _) => const SizedBox(height: 10),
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
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(color: domain.color, shape: BoxShape.circle),
                      child: Text('${module.week}', style: theme.textTheme.titleMedium),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            module.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelLarge?.copyWith(height: 1.25),
                          ),
                          const SizedBox(height: 2),
                          Text('Semaine ${module.week} · ${domain.short}', style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Icon(
                      done ? Icons.check_circle_rounded : Icons.chevron_right_rounded,
                      color: done ? theme.colorScheme.primary : theme.colorScheme.onSurfaceVariant,
                    ),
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
