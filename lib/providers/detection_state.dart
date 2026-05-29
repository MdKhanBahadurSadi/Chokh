import 'package:flutter/material.dart';
import '../models/detection_result.dart';

class DetectionState extends ChangeNotifier {
  List<DetectionResult> results = [];
  double fps = 0.0;

  int _frameCount = 0;
  DateTime _fpsTimer = DateTime.now();

  void update(List<DetectionResult> newResults) {
    results = newResults;
    _frameCount++;

    final now = DateTime.now();
    final elapsed = now.difference(_fpsTimer).inMilliseconds;

    if (elapsed >= 1000) {
      fps = double.parse((_frameCount / (elapsed / 1000.0)).toStringAsFixed(1));
      _frameCount = 0;
      _fpsTimer = now;
    }
    notifyListeners();
  }
}
