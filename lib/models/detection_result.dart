import 'package:equatable/equatable.dart';

class DetectionResult extends Equatable {
  final String label;
  final double confidence;
  final double top;
  final double left;
  final double bottom;
  final double right;

  const DetectionResult({
    required this.label,
    required this.confidence,
    required this.top,
    required this.left,
    required this.bottom,
    required this.right,
  });

  @override
  List<Object?> get props => [
        label,
        confidence,
        top,
        left,
        bottom,
        right,
      ];

  double get width => right - left;
  double get height => bottom - top;
}
