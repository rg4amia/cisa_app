import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';
import 'cisa_modules.dart';
import 'module_content_view.dart';

class ModuleDetailPage extends StatelessWidget {
  const ModuleDetailPage({super.key, required this.module});

  final CisaModuleContent module;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
            ],
          ),
        ),
      ),
    );
  }
}
