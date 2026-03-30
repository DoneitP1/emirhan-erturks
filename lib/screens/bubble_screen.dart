import 'dart:math';
import 'package:flutter/material.dart';
import '../haptics/haptic_manager.dart';
import '../models/bubble.dart';
import '../theme/app_colors.dart';

const _minBubbles = 8;
const _minSize = 48.0;
const _maxSize = 96.0;

const _bubbleColors = [
  AppColors.lavender,
  AppColors.softMint,
  AppColors.blushPink,
  Color(0xFFFFCC80), // peach
  AppColors.skyBlue,
  Color(0xFFEF9A9A), // soft red
  Color(0xFFFFF59D), // cream yellow
  Color(0xFFCE93D8), // light purple
];

class BubbleScreen extends StatefulWidget {
  const BubbleScreen({super.key});

  @override
  State<BubbleScreen> createState() => _BubbleScreenState();
}

class _BubbleScreenState extends State<BubbleScreen> {
  final _random = Random();
  final List<Bubble> _bubbles = [];
  final Set<int> _poppingIds = {};
  int _nextId = 0;

  Bubble _randomBubble(Size screenSize) {
    final size = _minSize + _random.nextDouble() * (_maxSize - _minSize);
    final maxX = max(0.0, screenSize.width - size);
    final maxY = max(0.0, screenSize.height - size);
    final x = _random.nextDouble() * maxX;
    final y = _random.nextDouble() * maxY;
    return Bubble(
      id: _nextId++,
      position: Offset(x, y),
      size: size,
      color: _bubbleColors[_random.nextInt(_bubbleColors.length)],
    );
  }

  void _spawnBubbles(Size screenSize) {
    while (_bubbles.length < _minBubbles) {
      _bubbles.add(_randomBubble(screenSize));
    }
  }

  Future<void> _popBubble(int id, Size screenSize) async {
    if (_poppingIds.contains(id)) return;
    HapticManager.popBubble();
    setState(() => _poppingIds.add(id));
    await Future.delayed(const Duration(milliseconds: 300));
    if (!mounted) return;
    setState(() {
      _bubbles.removeWhere((b) => b.id == id);
      _poppingIds.remove(id);
      _spawnBubbles(screenSize);
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenSize = Size(constraints.maxWidth, constraints.maxHeight);
        if (_bubbles.length < _minBubbles && constraints.maxWidth > 0 && constraints.maxHeight > 0) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (mounted) setState(() => _spawnBubbles(screenSize));
          });
        }

        return Container(
          color: AppColors.offWhiteBg,
          child: Stack(
            children: _bubbles.map((bubble) {
              final isPopping = _poppingIds.contains(bubble.id);
              return Positioned(
                left: bubble.position.dx,
                top: bubble.position.dy,
                child: GestureDetector(
                  onTap: () => _popBubble(bubble.id, screenSize),
                  child: AnimatedScale(
                    scale: isPopping ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 280),
                    curve: Curves.elasticIn,
                    child: Container(
                      width: bubble.size,
                      height: bubble.size,
                      decoration: BoxDecoration(
                        color: bubble.color.withOpacity(0.75),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: bubble.color.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
