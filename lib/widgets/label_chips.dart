import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:chokh/providers/detection_state.dart';

class LabelChips extends StatelessWidget {
  const LabelChips({super.key});

  @override
  Widget build(BuildContext context) {
    final state = context.watch<DetectionState>();
    final detections = state.results;

    if (detections.isEmpty) {
      return const SizedBox.shrink();
    }

    return Wrap(
      spacing: 8,
      runSpacing: 4,
      children: detections.map((det) {
        return Chip(
          label: Text(
            "${det.label} ${(det.confidence * 100).toStringAsFixed(0)}%",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
          backgroundColor: const Color(0xFF1A1A1A),
          padding: EdgeInsets.zero,
          materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
        );
      }).toList(),
    );
  }
}
