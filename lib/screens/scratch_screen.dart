import 'dart:math';
import 'package:flutter/material.dart';
import '../haptics/haptic_manager.dart';
import '../theme/app_colors.dart';

const _messages = [
  'Sen her zorluğun üstesinden gelebilirsin 💜',
  'Bu an geçecek, güçlü kal 🌿',
  'Nefes al. Her şey yoluna girecek 🌸',
  'Küçük adımlar da ilerledir 🌟',
  'Kendine karşı nazik ol 🕊️',
  'Bugün de buradasın — bu yeterli 💫',
  'Duyguların geçici, gücün kalıcı 🌈',
  'Kendini kutla, çok şey taşıyorsun 🫶',
];

class ScratchScreen extends StatefulWidget {
  const ScratchScreen({super.key});

  @override
  State<ScratchScreen> createState() => _ScratchScreenState();
}

class _ScratchScreenState extends State<ScratchScreen> {
  final _random = Random();
  late String _message;
  final List<Offset> _scratchPoints = [];
  double _totalLength = 0;
  Offset? _lastPoint;
  bool _revealed = false;

  @override
  void initState() {
    super.initState();
    _message = _messages[_random.nextInt(_messages.length)];
  }

  void _reset() {
    setState(() {
      _scratchPoints.clear();
      _totalLength = 0;
      _lastPoint = null;
      _revealed = false;
      _message = _messages[_random.nextInt(_messages.length)];
    });
  }

  void _onDragUpdate(DragUpdateDetails details, BoxConstraints constraints) {
    if (_revealed) return;
    final local = details.localPosition;
    setState(() {
      _scratchPoints.add(local);
      if (_lastPoint != null) {
        _totalLength += (local - _lastPoint!).distance;
      }
      _lastPoint = local;
      HapticManager.scratchTick();
      if (_totalLength > 4000 && !_revealed) {
        _revealed = true;
        HapticManager.scratchComplete();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.offWhiteBg,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Kazı & Keşfet',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w600,
                  color: AppColors.deepPurple,
                ),
              ),
              const SizedBox(height: 24),
              ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: SizedBox(
                  width: double.infinity,
                  height: 200,
                  child: Stack(
                    children: [
                      // Bottom layer — message
                      Container(
                        color: AppColors.surfacePurple,
                        alignment: Alignment.center,
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            _message,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w500,
                              color: Color(0xFF4A148C),
                            ),
                          ),
                        ),
                      ),
                      // Top layer — scratchable surface
                      if (!_revealed)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            return GestureDetector(
                              onPanStart: (d) {
                                setState(() {
                                  _lastPoint = d.localPosition;
                                  _scratchPoints.add(d.localPosition);
                                });
                              },
                              onPanUpdate: (d) => _onDragUpdate(d, constraints),
                              onPanEnd: (_) => setState(() => _lastPoint = null),
                              child: CustomPaint(
                                painter: _ScratchPainter(_scratchPoints),
                                size: Size(constraints.maxWidth, constraints.maxHeight),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              if (_revealed)
                TextButton(
                  onPressed: _reset,
                  child: const Text(
                    'Yeni mesaj',
                    style: TextStyle(
                      color: AppColors.deepPurple,
                      fontSize: 16,
                    ),
                  ),
                )
              else
                const Text(
                  'Yüzeyi kazıyarak mesajı ortaya çıkar',
                  style: TextStyle(
                    fontSize: 14,
                    color: AppColors.textMuted,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ScratchPainter extends CustomPainter {
  final List<Offset> points;

  const _ScratchPainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    canvas.saveLayer(Rect.fromLTWH(0, 0, size.width, size.height), Paint());

    // Draw grey overlay
    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      Paint()..color = const Color(0xFFB0BEC5),
    );

    // Erase scratched areas
    final clearPaint = Paint()..blendMode = BlendMode.clear;
    for (final point in points) {
      canvas.drawCircle(point, 32, clearPaint);
    }

    canvas.restore();
  }

  @override
  bool shouldRepaint(_ScratchPainter old) => old.points.length != points.length;
}
