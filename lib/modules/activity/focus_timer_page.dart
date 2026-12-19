import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../widgets/app_components.dart';
import 'activity_controller.dart';

/// Pomodoro-style focus timer. Every elapsed second counts toward today's study time.
class FocusTimerPage extends StatefulWidget {
  const FocusTimerPage({super.key});

  static void open() => Get.to<void>(() => const FocusTimerPage());

  @override
  State<FocusTimerPage> createState() => _FocusTimerPageState();
}

class _FocusTimerPageState extends State<FocusTimerPage> {
  static const _presets = [25, 45, 50];
  static const _breakMinutes = 5;

  int _minutes = 25;
  bool _break = false;
  bool _running = false;
  int _total = 25 * 60;
  int _left = 25 * 60;
  int _sessions = 0;
  DateTime? _lastTick;
  Timer? _timer;

  ActivityController get _activity => Get.find<ActivityController>();

  @override
  void dispose() {
    _flush();
    _timer?.cancel();
    super.dispose();
  }

  /// Adds the time elapsed since the last tick (focus phases only).
  void _flush() {
    final last = _lastTick;
    if (last == null) return;
    final now = DateTime.now();
    final secs = now.difference(last).inSeconds;
    if (secs <= 0) return;
    _lastTick = last.add(Duration(seconds: secs));
    if (!_break) _activity.logSeconds(secs);
  }

  void _start() {
    _lastTick = DateTime.now();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    setState(() => _running = true);
  }

  void _pause() {
    _flush();
    _timer?.cancel();
    _lastTick = null;
    setState(() => _running = false);
  }

  void _tick() {
    final last = _lastTick;
    if (last == null) return;
    final secs = DateTime.now().difference(last).inSeconds;
    if (secs <= 0) return;
    _flush();
    setState(() => _left = (_left - secs).clamp(0, _total));
    if (_left == 0) _phaseDone();
  }

  void _phaseDone() {
    _timer?.cancel();
    _lastTick = null;
    final wasFocus = !_break;
    if (wasFocus) _sessions++;
    _break = wasFocus;
    _total = _left = (_break ? _breakMinutes : _minutes) * 60;
    _running = false;
    setState(() {});
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(wasFocus ? 'Session terminée 🎉 Prends $_breakMinutes min de pause.' : 'Pause finie, on reprend ?'),
    ));
  }

  void _reset() {
    _pause();
    setState(() {
      _break = false;
      _total = _left = _minutes * 60;
    });
  }

  void _pick(int m) {
    if (_running) return;
    setState(() {
      _minutes = m;
      _break = false;
      _total = _left = m * 60;
    });
  }

  String get _clock {
    final m = (_left ~/ 60).toString().padLeft(2, '0');
    final s = (_left % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = _break ? theme.colorScheme.tertiary : theme.colorScheme.primary;
    return Scaffold(
      appBar: AppBar(title: const Text('Session de concentration')),
      body: AppGridBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(24),
            children: [
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  for (final m in _presets)
                    AppPillChip(label: '$m min', selected: m == _minutes, onTap: () => _pick(m)),
                ],
              ),
              const SizedBox(height: 32),
              Center(
                child: SizedBox(
                  width: 260,
                  height: 260,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox.expand(
                        child: CircularProgressIndicator(
                          value: _total == 0 ? 0 : _left / _total,
                          strokeWidth: 12,
                          strokeCap: StrokeCap.round,
                          color: color,
                          backgroundColor: theme.colorScheme.surfaceContainerHighest,
                        ),
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(_clock, style: theme.textTheme.displayMedium?.copyWith(fontWeight: FontWeight.w700)),
                          Text(_break ? 'Pause' : 'Concentration', style: theme.textTheme.titleMedium),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filledTonal(onPressed: _reset, icon: const Icon(Icons.restart_alt_rounded)),
                  const SizedBox(width: 16),
                  FilledButton.icon(
                    onPressed: _running ? _pause : _start,
                    icon: Icon(_running ? Icons.pause_rounded : Icons.play_arrow_rounded),
                    label: Text(_running ? 'Pause' : 'Démarrer'),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              Obx(() {
                final s = _activity.todayStats;
                final card = context.tint(AppTints.mint);
                final onCard = readableOn(card);
                return AppSurfaceCard(
                  color: card,
                  child: Row(
                    children: [
                      Icon(Icons.timer_outlined, color: onCard),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Aujourd’hui : ${s.minutes} / ${_activity.minuteGoal.value} min'
                          '${_sessions > 0 ? ' · $_sessions session${_sessions > 1 ? 's' : ''}' : ''}',
                          style: theme.textTheme.titleSmall?.copyWith(color: onCard),
                        ),
                      ),
                    ],
                  ),
                );
              }),
              const SizedBox(height: 12),
              Text(
                'Garde l’écran de l’application ouvert : le temps passé ici compte pour ta série et ton objectif du jour.',
                style: theme.textTheme.bodySmall,
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
