import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../modules/cisa_domains.dart';
import '../modules/cisa_modules.dart';
import '../modules/cisa_tags.dart';
import '../modules/module_annotations.dart';
import '../modules/module_detail_page.dart';

class ModuleSearchPage extends StatefulWidget {
  const ModuleSearchPage({super.key});

  static void open() => Get.to<void>(
        () => const ModuleSearchPage(),
        transition: Transition.rightToLeftWithFade,
      );

  @override
  State<ModuleSearchPage> createState() => _ModuleSearchPageState();
}

class _ModuleSearchPageState extends State<ModuleSearchPage> {
  final _search = TextEditingController();
  final _focusNode = FocusNode();
  bool _onlyAnnotated = false;
  bool _onlyGoals = false;

  @override
  void dispose() {
    _search.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final annotations = Get.find<ModuleAnnotationController>();

    return Obx(() {
      final query = _search.text.trim();
      final results = _searchModules(query, annotations.annotations.toList());

      return Scaffold(
        body: SafeArea(
          child: AppGridBackground(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 110),
              children: [
                AppPageHeader(
                  title: 'Recherche',
                  subtitle:
                      'Trouve rapidement un module, un tag, une note ou une notion clé.',
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      TextButton.icon(
                        onPressed: () {
                          _search.clear();
                          setState(() {});
                          _focusNode.requestFocus();
                        },
                        icon: const Icon(Icons.restart_alt_rounded),
                        label: const Text('Réinitialiser'),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        onPressed: () => Get.back<void>(),
                        child: const Text('Fermer'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _search,
                  focusNode: _focusNode,
                  onChanged: (_) => setState(() {}),
                  textInputAction: TextInputAction.search,
                  decoration: InputDecoration(
                    hintText: 'Module, domaine, tag, note, notion…',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            tooltip: 'Effacer',
                            onPressed: () {
                              _search.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                    filled: true,
                    fillColor: theme.colorScheme.surface,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: [
                    FilterChip(
                      selected: _onlyAnnotated,
                      avatar: const Icon(Icons.note_alt_rounded, size: 18),
                      label: const Text('Avec note privée'),
                      onSelected: (selected) => setState(() => _onlyAnnotated = selected),
                    ),
                    FilterChip(
                      selected: _onlyGoals,
                      avatar: const Icon(Icons.flag_rounded, size: 18),
                      label: const Text('Objectifs uniquement'),
                      onSelected: (selected) => setState(() => _onlyGoals = selected),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (query.isEmpty)
                  AppSurfaceCard(
                    child: Text(
                      'Tape un mot-clé pour chercher dans les modules, les tags et tes notes.',
                      style: theme.textTheme.bodyLarge,
                    ),
                  )
                else if (results.isEmpty)
                  AppSurfaceCard(
                    child: Text(
                      'Aucun résultat trouvé.',
                      style: theme.textTheme.bodyLarge,
                    ),
                  )
                else
                  for (final result in results)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: _SearchResultCard(result: result),
                    ),
              ],
            ),
          ),
        ),
      );
    });
  }

  List<_SearchResult> _searchModules(String query, List<LearnerAnnotation> annotations) {
    final normalized = query.trim().toLowerCase();
    final items = <_SearchResult>[];

    for (final module in cisaModules) {
      final domain = CisaDomain.forModule(module.module);
      final moduleTags = tagsOf(module.module);
      final annotationHits = annotations.where((item) => item.module == module.module).toList();
      final noteText = annotationHits
          .map((item) => '${item.quote} ${item.note ?? ''} ${item.tags.join(' ')}')
          .join(' ')
          .toLowerCase();

      final searchable = <String>[
        module.module.toString(),
        'module ${module.module}',
        'semaine ${module.week}',
        domain.short,
        domain.name,
        module.title,
        module.summary,
        module.goals.join(' '),
        module.keyPoints.join(' '),
        moduleTags.join(' '),
        noteText,
      ].join(' ').toLowerCase();

      if (normalized.isNotEmpty && !searchable.contains(normalized)) {
        continue;
      }
      if (_onlyAnnotated && annotationHits.isEmpty) {
        continue;
      }
      if (_onlyGoals && normalized.isNotEmpty &&
          !module.goals.join(' ').toLowerCase().contains(normalized)) {
        continue;
      }

      final score = _score(normalized, module, domain, moduleTags, annotationHits);
      items.add(_SearchResult(
        module: module,
        domain: domain,
        tags: moduleTags,
        annotations: annotationHits,
        score: score,
      ));
    }

    items.sort((a, b) {
      final byScore = b.score.compareTo(a.score);
      if (byScore != 0) return byScore;
      return a.module.module.compareTo(b.module.module);
    });
    return items;
  }

  double _score(
    String query,
    CisaModuleContent module,
    CisaDomain domain,
    List<String> tags,
    List<LearnerAnnotation> annotations,
  ) {
    if (query.isEmpty) return 1;

    double points = 0;
    final lowerTitle = module.title.toLowerCase();
    final lowerSummary = module.summary.toLowerCase();
    final lowerGoals = module.goals.join(' ').toLowerCase();
    final lowerKeyPoints = module.keyPoints.join(' ').toLowerCase();
    final lowerTags = tags.join(' ').toLowerCase();
    final lowerAnnotations = annotations
        .map((item) => '${item.quote} ${item.note ?? ''} ${item.tags.join(' ')}')
        .join(' ')
        .toLowerCase();

    if (lowerTitle.contains(query)) points += 80;
    if (lowerSummary.contains(query)) points += 45;
    if (lowerGoals.contains(query)) points += 35;
    if (lowerKeyPoints.contains(query)) points += 30;
    if (lowerTags.contains(query)) points += 55;
    if (lowerAnnotations.contains(query)) points += 60;
    if (domain.short.toLowerCase().contains(query) || domain.name.toLowerCase().contains(query)) {
      points += 40;
    }
    if (module.module.toString() == query || 'module ${module.module}' == query) {
      points += 100;
    }
    if ('semaine ${module.week}' == query) {
      points += 70;
    }
    return points;
  }
}

class _SearchResult {
  const _SearchResult({
    required this.module,
    required this.domain,
    required this.tags,
    required this.annotations,
    required this.score,
  });

  final CisaModuleContent module;
  final CisaDomain domain;
  final List<String> tags;
  final List<LearnerAnnotation> annotations;
  final double score;
}

class _SearchResultCard extends StatelessWidget {
  const _SearchResultCard({required this.result});

  final _SearchResult result;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final card = context.tint(result.domain.color);
    final onCard = readableOn(card);
    final firstNote = result.annotations.isEmpty ? null : result.annotations.first;

    return AppSurfaceCard(
      color: card,
      radius: 26,
      onTap: () => ModuleDetailPage.open(result.module),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${result.domain.short} · Semaine ${result.module.week} · Module ${result.module.module}',
                      style: theme.textTheme.labelLarge?.copyWith(color: onCard.withValues(alpha: 0.9)),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      result.module.title,
                      style: theme.textTheme.titleMedium?.copyWith(color: onCard),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                result.score.toStringAsFixed(0),
                style: theme.textTheme.labelLarge?.copyWith(color: onCard),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            result.module.summary,
            style: theme.textTheme.bodyMedium?.copyWith(color: onCard.withValues(alpha: 0.88)),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final tag in result.tags.take(4))
                _ResultChip('#$tag', color: onCard),
              if (result.annotations.isNotEmpty)
                _ResultChip('${result.annotations.length} note${result.annotations.length > 1 ? 's' : ''}', color: onCard),
            ],
          ),
          if (firstNote != null) ...[
            const SizedBox(height: 10),
            Text(
              firstNote.note ?? firstNote.quote,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodySmall?.copyWith(color: onCard.withValues(alpha: 0.88)),
            ),
          ],
          const SizedBox(height: 10),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: () => ModuleDetailPage.open(result.module),
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Ouvrir'),
            ),
          ),
        ],
      ),
    );
  }
}

class _ResultChip extends StatelessWidget {
  const _ResultChip(this.label, {required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(label),
    );
  }
}
