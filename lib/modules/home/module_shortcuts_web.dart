// ignore_for_file: deprecated_member_use, avoid_web_libraries_in_flutter

import 'dart:html' as html;
import 'dart:ui_web' as ui_web;

import 'package:flutter/material.dart';

import '../modules/cisa_modules.dart';

int _viewId = 0;
final Set<String> _registeredViewTypes = <String>{};

Widget buildModuleShortcuts(
  BuildContext context,
  List<CisaModuleContent> modules,
  ValueChanged<int> onOpen,
) {
  final viewType = 'module-shortcuts-${_viewId++}';

  if (_registeredViewTypes.add(viewType)) {
    ui_web.platformViewRegistry.registerViewFactory(viewType, (int viewId) {
      final colors = Theme.of(context).colorScheme;
      final root = html.DivElement()
        ..style.display = 'grid'
        ..style.gridTemplateColumns = 'repeat(2, minmax(0, 1fr))'
        ..style.gap = '12px'
        ..style.width = '100%';

      for (final module in modules) {
        final button = html.ButtonElement()
          ..type = 'button'
          ..style.height = '150px'
          ..style.padding = '14px'
          ..style.borderRadius = '24px'
          ..style.border = '1px solid ${colors.outlineVariant.withValues(alpha: 0.72).toCssRgba()}'
          ..style.backgroundColor = colors.surface.toCssRgba()
          ..style.boxShadow = '0 8px 24px rgba(15, 23, 42, 0.06)'
          ..style.textAlign = 'left'
          ..style.cursor = 'pointer'
          ..style.display = 'flex'
          ..style.flexDirection = 'column'
          ..style.justifyContent = 'space-between'
          ..style.whiteSpace = 'normal'
          ..style.fontFamily = 'inherit'
          ..style.fontSize = '14px';

        final title = html.DivElement()
          ..text = 'Semaine ${module.week}'
          ..style.fontWeight = '600'
          ..style.color = colors.onSurface.toCssRgba();

        final subtitle = html.DivElement()
          ..text = module.title
          ..style.opacity = '0.78'
          ..style.lineHeight = '1.3'
          ..style.color = colors.onSurfaceVariant.toCssRgba();

        button.children.addAll([title, subtitle]);
        button.onClick.listen((_) => onOpen(module.week));
        root.children.add(button);
      }

      return root;
    });
  }

  return SizedBox(
    height: ((modules.length / 2).ceil() * 162).toDouble(),
    child: HtmlElementView(viewType: viewType),
  );
}

extension on Color {
  String toCssRgba() => 'rgba($red, $green, $blue, ${opacity.toStringAsFixed(3)})';
}
