import 'package:flutter/material.dart';

class Bubble {
  final int id;
  final Offset position;
  final double size;
  final Color color;

  const Bubble({
    required this.id,
    required this.position,
    required this.size,
    required this.color,
  });
}
