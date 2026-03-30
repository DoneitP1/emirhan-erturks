import 'package:flutter/material.dart';
import '../haptics/haptic_manager.dart';

enum _Phase {
  inhale('Nefes al', Duration(seconds: 4), 1.4),
  hold('Tut', Duration(seconds: 4), 1.4),
  exhale('Nefes ver', Duration(seconds: 6), 0.7);

  const _Phase(this.label, this.duration, this.scale);
  final String label;
  final Duration duration;
  final double scale;
}

class BreathScreen extends StatefulWidget {
  const BreathScreen({super.key});

  @override
  State<BreathScreen> createState() => _BreathScreenState();
}

class _BreathScreenState extends State<BreathScreen> {
  _Phase _phase = _Phase.inhale;
  bool _active = true;

  @override
  void initState() {
    super.initState();
    _runCycle();
  }

  @override
  void dispose() {
    _active = false;
    super.dispose();
  }

  Future<void> _runCycle() async {
    while (_active && mounted) {
      for (final phase in _Phase.values) {
        if (!_active || !mounted) return;
        setState(() => _phase = phase);
        HapticManager.breathTick();
        await Future.delayed(phase.duration);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFFF3F8FF),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 280,
              height: 280,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  // Outer glow
                  AnimatedContainer(
                    duration: _phase == _Phase.exhale
                        ? const Duration(seconds: 6)
                        : const Duration(seconds: 4),
                    curve: Curves.easeInOut,
                    width: 280 * _phase.scale * 1.1,
                    height: 280 * _phase.scale * 1.1,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFF90CAF9).withOpacity(0.2),
                    ),
                  ),
                  // Main circle
                  AnimatedContainer(
                    duration: _phase == _Phase.exhale
                        ? const Duration(seconds: 6)
                        : const Duration(seconds: 4),
                    curve: Curves.easeInOut,
                    width: 260 * _phase.scale,
                    height: 260 * _phase.scale,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF90CAF9),
                    ),
                    alignment: Alignment.center,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 400),
                      child: Text(
                        _phase.label,
                        key: ValueKey(_phase),
                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF1A237E),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            const Text(
              'Döngü: Nefes al 4s · Tut 4s · Nefes ver 6s',
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF78909C),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
