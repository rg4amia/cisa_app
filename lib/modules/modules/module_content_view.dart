import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart' show rootBundle;

import '../../widgets/app_components.dart';

/// Loads and renders the full course content of a module (from docs-rag).
class ModuleContentView extends StatefulWidget {
  const ModuleContentView({super.key, required this.module});

  final int module;

  @override
  State<ModuleContentView> createState() => _ModuleContentViewState();
}

class _ModuleContentViewState extends State<ModuleContentView> {
  late final Future<List<dynamic>> _future = rootBundle
      .loadString('assets/modules/module_${widget.module}.json')
      .then((raw) => jsonDecode(raw) as List<dynamic>);

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _future,
      builder: (context, snap) {
        if (snap.hasError) {
          return const Text('Contenu du cours indisponible.');
        }
        if (!snap.hasData) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [for (final b in snap.data!) _block(context, b as Map<String, dynamic>)],
        );
      },
    );
  }

  List<TextSpan> _spans(List<dynamic> segs, {bool forceBold = false}) => [
        for (final s in segs)
          TextSpan(
            text: (s as List)[0] as String,
            style: (s[1] == true || forceBold) ? const TextStyle(fontWeight: FontWeight.w800) : null,
          ),
      ];

  Widget _block(BuildContext context, Map<String, dynamic> b) {
    final theme = Theme.of(context);
    switch (b['t']) {
      case 'h2':
        return Padding(
          padding: const EdgeInsets.only(top: 24, bottom: 8),
          child: Text.rich(
            TextSpan(children: _spans(b['s'] as List)),
            style: theme.textTheme.titleLarge,
          ),
        );
      case 'h3':
        return Padding(
          padding: const EdgeInsets.only(top: 16, bottom: 6),
          child: Text.rich(
            TextSpan(children: _spans(b['s'] as List)),
            style: theme.textTheme.titleMedium,
          ),
        );
      case 'li':
        return Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 9, right: 10, left: 4),
                child: Container(
                  width: 6,
                  height: 6,
                  decoration: BoxDecoration(color: theme.colorScheme.primary, shape: BoxShape.circle),
                ),
              ),
              Expanded(
                child: Text.rich(
                  TextSpan(children: _spans(b['s'] as List)),
                  style: theme.textTheme.bodyLarge,
                ),
              ),
            ],
          ),
        );
      case 'table':
        return _table(context, (b['rows'] as List).map((r) => (r as List).cast<String>()).toList());
      default:
        return Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Text.rich(
            TextSpan(children: _spans(b['s'] as List)),
            style: theme.textTheme.bodyLarge,
          ),
        );
    }
  }

  Widget _table(BuildContext context, List<List<String>> rows) {
    final theme = Theme.of(context);
    if (rows.isEmpty) return const SizedBox.shrink();
    final cols = rows.map((r) => r.length).reduce((a, b) => a > b ? a : b);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Table(
            defaultColumnWidth: const FixedColumnWidth(170),
            border: TableBorder.all(color: theme.colorScheme.outline),
            children: [
              for (var i = 0; i < rows.length; i++)
                TableRow(
                  decoration: BoxDecoration(
                    color: i == 0 ? AppTints.blue : theme.colorScheme.surface,
                  ),
                  children: [
                    for (var c = 0; c < cols; c++)
                      Padding(
                        padding: const EdgeInsets.all(10),
                        child: Text(
                          c < rows[i].length ? rows[i][c] : '',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.colorScheme.onSurface,
                            fontWeight: i == 0 ? FontWeight.w800 : FontWeight.w400,
                          ),
                        ),
                      ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}
