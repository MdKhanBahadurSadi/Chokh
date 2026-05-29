import 'package:chokh/models/detection_result.dart';
import 'package:chokh/core/constants.dart';

class Postprocessor {
  static List<DetectionResult> filter({
    required List<dynamic> boxes,
    required List<dynamic> classes,
    required List<dynamic> scores,
    required List<String> labels,
    required double confidenceThreshold,
  }) {
    final List<DetectionResult> results = [];

    // TFLite SSD output shapes are typically [1, 10, 4], [1, 10], [1, 10]
    final List<dynamic> outputBoxes = boxes[0];
    final List<dynamic> outputClasses = classes[0];
    final List<dynamic> outputScores = scores[0];

    for (int i = 0; i < 10; i++) {
      final double score = outputScores[i] as double;

      if (score < confidenceThreshold) continue;

      final int classIndex = (outputClasses[i] as double).toInt();
      final String label = classIndex < labels.length ? labels[classIndex] : 'Unknown';

      final List<dynamic> box = outputBoxes[i];
      // TFLite SSD BBox order: [top, left, bottom, right]
      final double top = (box[0] as double).clamp(0.0, 1.0);
      final double left = (box[1] as double).clamp(0.0, 1.0);
      final double bottom = (box[2] as double).clamp(0.0, 1.0);
      final double right = (box[3] as double).clamp(0.0, 1.0);

      results.add(
        DetectionResult(
          label: label,
          confidence: score,
          top: top,
          left: left,
          bottom: bottom,
          right: right,
        ),
      );
    }

    // Sort by confidence descending
    results.sort((a, b) => b.confidence.compareTo(a.confidence));

    // Return at most maxDetections
    return results.take(AppConstants.maxDetections).toList();
  }
}
