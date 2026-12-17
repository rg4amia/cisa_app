import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../progress/progress_controller.dart';

import '../../widgets/app_components.dart';
import 'cisa_domains.dart';
import 'cisa_modules.dart';
import 'module_content_view.dart';

class ModuleDetailPage extends StatelessWidget {
  const ModuleDetailPage({super.key, required this.module});

  final CisaModuleContent module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final progress = Get.find<ProgressController>();
    return Scaffold(
      body: SafeArea(
        child: AppGridBackground(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton.filledTonal(
                  onPressed: () => Navigator.of(context).pop(),
                  icon: const Icon(Icons.arrow_back_rounded),
                ),
              ),
              const SizedBox(height: 12),
              AppPageHeader(
                title: 'Semaine ${module.week} · Module ${module.module}',
                subtitle: module.title,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _InfoPill(
                    label: CisaDomain.forModule(module.module).weight == null
                        ? CisaDomain.forModule(module.module).short
                        : '${CisaDomain.forModule(module.module).short} · ${CisaDomain.forModule(module.module).weight}',
                    color: CisaDomain.forModule(module.module).color,
                    icon: Icons.layers_rounded,
                  ),
                  if (module.module > 1)
                    _InfoPill(label: '10 h', color: theme.colorScheme.surfaceContainerHighest, icon: Icons.schedule_rounded),
                ],
              ),
              const SizedBox(height: 20),
              const AppSectionTitle(title: 'OBJECTIFS'),
              const SizedBox(height: 8),
              ...module.goals.map((g) => AppBullet(text: g)),
              const SizedBox(height: 12),
              const AppSectionTitle(title: 'POINTS CLÉS'),
              const SizedBox(height: 8),
              ...module.keyPoints.map((p) => AppBullet(text: p)),
              const SizedBox(height: 12),
              const AppSectionTitle(title: 'RÉSUMÉ'),
              const SizedBox(height: 8),
              Text(module.summary, style: theme.textTheme.bodyLarge),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 4),
              const AppSectionTitle(title: 'COURS COMPLET'),
              ModuleContentView(module: module.module),
              const SizedBox(height: 24),
              Obx(() {
                final done = progress.isDone(module.module);
                return FilledButton.icon(
                  style: done
                      ? FilledButton.styleFrom(
                          backgroundColor: theme.colorScheme.surfaceContainerHighest,
                          foregroundColor: theme.colorScheme.primary,
                        )
                      : null,
                  onPressed: () => progress.toggle(module.module),
                  icon: Icon(done ? Icons.check_circle_rounded : Icons.check_rounded),
                  label: Text(done ? 'Module terminé' : 'Marquer comme terminé'),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label, required this.color, required this.icon});

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(999)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: theme.colorScheme.primary),
          const SizedBox(width: 6),
          Text(label, style: theme.textTheme.labelMedium?.copyWith(color: theme.colorScheme.primary)),
        ],
      ),
    );
  }
}
