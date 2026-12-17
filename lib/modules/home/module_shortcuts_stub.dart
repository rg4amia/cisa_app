import 'package:flutter/material.dart';

import '../../widgets/app_components.dart';
import '../modules/cisa_modules.dart';

Widget buildModuleShortcuts(
  BuildContext context,
  List<CisaModuleContent> modules,
  ValueChanged<int> onOpen,
) {
  return GridView.count(
    crossAxisCount: 2,
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    mainAxisSpacing: 12,
    crossAxisSpacing: 12,
    childAspectRatio: 1.55,
    children: modules
        .map(
          (module) => AppSurfaceCard(
            padding: const EdgeInsets.all(14),
            radius: 24,
            onTap: () => onOpen(module.week),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Semaine ${module.week}', style: Theme.of(context).textTheme.titleMedium),
                Text(
                  module.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                ),
              ],
            ),
          ),
        )
        .toList(),
  );
}
