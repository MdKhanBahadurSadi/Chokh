import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chokh/providers/detection_state.dart';

class FpsOverlay extends StatelessWidget {
  const FpsOverlay({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DetectionState>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.black54,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        "${state.fps.toStringAsFixed(1)} FPS  •  ${state.results.length} obj",
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
