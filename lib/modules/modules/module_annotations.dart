import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LearnerAnnotation {
  const LearnerAnnotation({
    required this.id,
    required this.module,
    required this.anchor,
    required this.quote,
    this.tags = const [],
    this.note,
  });

  final String id;
  final int module;
  final String anchor;
  final String quote;
  final List<String> tags;
  final String? note;

  factory LearnerAnnotation.fromJson(Map<String, dynamic> json) =>
      LearnerAnnotation(
        id: json['id'] as String,
        module: json['module'] as int,
        anchor: json['anchor'] as String,
        quote: json['quote'] as String,
        tags: (json['tags'] as List<dynamic>? ?? const []).cast<String>(),
        note: json['note'] as String?,
      );

  Map<String, dynamic> toJson() => {
    'id': id,
    'module': module,
    'anchor': anchor,
    'quote': quote,
    'tags': tags,
    'note': note,
  };
}

class ModuleAnnotationController extends GetxController {
  static const _storageKey = 'module_annotations_v1';

  final annotations = <LearnerAnnotation>[].obs;
  late Future<void> _loaded;

  @override
  void onInit() {
    super.onInit();
    _loaded = _load();
  }

  List<LearnerAnnotation> forAnchor(int module, String anchor) => annotations
      .where((item) => item.module == module && item.anchor == anchor)
      .toList();

  Future<void> addTag({
    required int module,
    required String anchor,
    required String quote,
    required String tag,
  }) => _upsert(module: module, anchor: anchor, quote: quote, tag: tag);

  Future<void> addNote({
    required int module,
    required String anchor,
    required String quote,
    required String note,
  }) => _upsert(module: module, anchor: anchor, quote: quote, note: note);

  Future<void> remove(String id) async {
    await _loaded;
    annotations.removeWhere((item) => item.id == id);
    await _save();
  }

  Future<void> replaceAll(List<LearnerAnnotation> items) async {
    await _loaded;
    annotations
      ..clear()
      ..addAll(items);
    await _save();
  }

  Future<void> _upsert({
    required int module,
    required String anchor,
    required String quote,
    String? tag,
    String? note,
  }) async {
    await _loaded;
    final index = annotations.indexWhere(
      (item) =>
          item.module == module && item.anchor == anchor && item.quote == quote,
    );
    if (index < 0) {
      annotations.add(
        LearnerAnnotation(
          id: DateTime.now().microsecondsSinceEpoch.toString(),
          module: module,
          anchor: anchor,
          quote: quote,
          tags: tag == null ? const [] : [tag],
          note: note,
        ),
      );
    } else {
      final current = annotations[index];
      annotations[index] = LearnerAnnotation(
        id: current.id,
        module: current.module,
        anchor: current.anchor,
        quote: current.quote,
        tags: tag == null ? current.tags : {...current.tags, tag}.toList(),
        note: note ?? current.note,
      );
    }
    await _save();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_storageKey);
      if (raw == null) return;
      final decoded = jsonDecode(raw) as List<dynamic>;
      annotations.assignAll(
        decoded.map(
          (item) => LearnerAnnotation.fromJson(item as Map<String, dynamic>),
        ),
      );
    } catch (_) {
      annotations.clear();
    }
  }

  Future<void> _save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _storageKey,
        jsonEncode(annotations.map((item) => item.toJson()).toList()),
      );
    } catch (_) {
      // Keep edits available in memory when local storage is unavailable.
    }
  }
}

/// Select a word, phrase, or paragraph to attach a private tag or note.
class AnnotatableText extends StatelessWidget {
  const AnnotatableText({
    super.key,
    required this.module,
    required this.anchor,
    required this.text,
    this.style,
  });

  final int module;
  final String anchor;
  final TextSpan text;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<ModuleAnnotationController>();
    final theme = Theme.of(context);
    final plainText = text.toPlainText();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SelectableText.rich(
          text,
          style: style,
          contextMenuBuilder: (context, editableTextState) {
            final buttons = [...editableTextState.contextMenuButtonItems];
            for (final action in [
              ('Ajouter un tag', Icons.sell_outlined, true),
              ('Ajouter une note', Icons.note_add_outlined, false),
            ]) {
              buttons.add(
                ContextMenuButtonItem(
                  label: action.$1,
                  onPressed: () {
                    final selection =
                        editableTextState.textEditingValue.selection;
                    final quote = selection.textInside(plainText).trim();
                    editableTextState.hideToolbar();
                    if (quote.isEmpty) return;
                    _editAnnotation(
                      context,
                      controller,
                      quote,
                      isTag: action.$3,
                    );
                  },
                ),
              );
            }
            return AdaptiveTextSelectionToolbar.buttonItems(
              anchors: editableTextState.contextMenuAnchors,
              buttonItems: buttons,
            );
          },
        ),
        Obx(() {
          final items = controller.forAnchor(module, anchor);
          if (items.isEmpty) return const SizedBox.shrink();
          return Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                for (final item in items)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.fromLTRB(12, 10, 8, 10),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primary.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: theme.colorScheme.primary.withValues(
                          alpha: 0.14,
                        ),
                      ),
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '« ${item.quote} »',
                                style: theme.textTheme.bodySmall?.copyWith(
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              if (item.tags.isNotEmpty) ...[
                                const SizedBox(height: 6),
                                Wrap(
                                  spacing: 6,
                                  children: [
                                    for (final tag in item.tags)
                                      Chip(
                                        visualDensity: VisualDensity.compact,
                                        label: Text('#$tag'),
                                        avatar: const Icon(
                                          Icons.sell_outlined,
                                          size: 16,
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                              if (item.note != null) ...[
                                const SizedBox(height: 5),
                                Text(
                                  item.note!,
                                  style: theme.textTheme.bodyMedium,
                                ),
                              ],
                            ],
                          ),
                        ),
                        IconButton(
                          tooltip: 'Supprimer cette annotation',
                          visualDensity: VisualDensity.compact,
                          onPressed: () => controller.remove(item.id),
                          icon: const Icon(Icons.close_rounded, size: 18),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Future<void> _editAnnotation(
    BuildContext context,
    ModuleAnnotationController controller,
    String quote, {
    required bool isTag,
  }) async {
    String draft = '';
    final value = await showDialog<String>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(isTag ? 'Ajouter un tag' : 'Ajouter une note'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Sélection : « $quote »',
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 12),
              TextField(
                autofocus: true,
                maxLength: isTag ? 32 : 500,
                maxLines: isTag ? 1 : 4,
                minLines: 1,
                decoration: InputDecoration(
                  hintText: isTag ? 'Ex. : #risque' : 'Écris ta note personnelle',
                  border: const OutlineInputBorder(),
                ),
                onChanged: (text) => draft = text,
                onSubmitted: (text) => Navigator.pop(dialogContext, text),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, draft),
            child: const Text('Enregistrer'),
          ),
        ],
      ),
    );
    final normalized = value?.trim().replaceFirst(RegExp(r'^#+'), '');
    if (normalized == null || normalized.isEmpty) return;
    if (isTag) {
      await controller.addTag(
        module: module,
        anchor: anchor,
        quote: quote,
        tag: normalized,
      );
    } else {
      await controller.addNote(
        module: module,
        anchor: anchor,
        quote: quote,
        note: normalized,
      );
    }
  }
}
