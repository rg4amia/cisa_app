import 'dart:math';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import '../modules/cisa_domains.dart';
import 'quiz_controller.dart';
import 'quiz_session_page.dart';

/// Domains tested so far, weakest first (domains never attempted are left out).
List<CisaDomain> weakestDomains(Map<int, int?> scores, {int count = 2}) {
  final tested = CisaDomain.all.where((d) => scores[d.id] != null).toList()
    ..sort((a, b) => scores[a.id]!.compareTo(scores[b.id]!));
  return tested.take(count).toList();
}

/// Radar of the score per domain, plus a quiz focused on the weakest ones.
class WeakPointsCard extends StatelessWidget {
  const WeakPointsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final quiz = Get.find<QuizController>();
    final theme = Theme.of(context);
    final scores = {for (final d in CisaDomain.all) d.id: quiz.domainScore(d)};
    final weak = weakestDomains(scores);
    final hasData = scores.values.any((s) => s != null);

    return AppSurfaceCard(
      radius: 28,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Points faibles', style: theme.textTheme.titleLarge),
          const SizedBox(height: 4),
          Text(
            hasData
                ? 'Meilleur score moyen par domaine (QCM, évaluations).'
                : 'Fais un QCM pour voir ton niveau par domaine.',
            style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          Center(
            child: SizedBox(
              width: 280,
              height: 260,
              child: CustomPaint(
                painter: _RadarPainter(
                  labels: [for (final d in CisaDomain.all) d.short],
                  values: [for (final d in CisaDomain.all) scores[d.id]],
                  line: theme.colorScheme.primary,
                  grid: theme.colorScheme.outline,
                  text: theme.textTheme.labelMedium ?? const TextStyle(fontSize: 12),
                  threshold: QuizController.passPct,
                  thresholdColor: context.okLine,
                ),
              ),
            ),
          ),
          if (weak.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'À travailler : ${weak.map((d) => '${d.short} (${scores[d.id]} %)').join(', ')}',
              style: theme.textTheme.titleSmall,
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => QuizSessionPage.open(
                  title: 'Quiz points faibles',
                  questions: quiz.mixed(count: 20, modules: [for (final d in weak) ...CisaDomain.modulesOf(d.id)]),
                  resultKey: 'weak',
                ),
                icon: const Icon(Icons.track_changes_rounded),
                label: const Text('Quiz ciblé · 20 questions'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RadarPainter extends CustomPainter {
  _RadarPainter({
    required this.labels,
    required this.values,
    required this.line,
    required this.grid,
    required this.text,
    required this.threshold,
    required this.thresholdColor,
  });

  final List<String> labels;
  final List<int?> values;
  final Color line;
  final Color grid;
  final TextStyle text;
  final int threshold;
  final Color thresholdColor;

  @override
  void paint(Canvas canvas, Size size) {
    final n = labels.length;
    final center = size.center(Offset.zero);
    final radius = min(size.width, size.height) / 2 - 38;
    Offset at(int i, double f) {
      final a = -pi / 2 + 2 * pi * i / n;
      return center + Offset(cos(a), sin(a)) * (radius * f);
    }

    final gridPaint = Paint()
      ..color = grid
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    for (final f in [0.25, 0.5, 0.75, 1.0]) {
      canvas.drawPath(Path()..addPolygon([for (var i = 0; i < n; i++) at(i, f)], true), gridPaint);
    }
    for (var i = 0; i < n; i++) {
      canvas.drawLine(center, at(i, 1), gridPaint);
    }
    // Pass threshold ring.
    canvas.drawPath(
      Path()..addPolygon([for (var i = 0; i < n; i++) at(i, threshold / 100)], true),
      Paint()
        ..color = thresholdColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
    );

    final pts = [for (var i = 0; i < n; i++) at(i, (values[i] ?? 0) / 100)];
    canvas.drawPath(Path()..addPolygon(pts, true), Paint()..color = line.withValues(alpha: 0.22));
    canvas.drawPath(
      Path()..addPolygon(pts, true),
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5
        ..strokeJoin = StrokeJoin.round,
    );
    for (final p in pts) {
      canvas.drawCircle(p, 4, Paint()..color = line);
    }

    for (var i = 0; i < n; i++) {
      final tp = TextPainter(
        text: TextSpan(text: '${labels[i]}\n${values[i] == null ? '–' : '${values[i]} %'}', style: text),
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      )..layout();
      final pos = at(i, 1) + (at(i, 1) - center) / radius * 24;
      tp.paint(canvas, pos - Offset(tp.width / 2, tp.height / 2));
    }
  }

  @override
  bool shouldRepaint(_RadarPainter old) =>
      old.values != values || old.line != line || old.grid != grid || old.thresholdColor != thresholdColor;
}
