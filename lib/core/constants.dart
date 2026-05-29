abstract class AppConstants {
  static const String modelAssetPath = 'assets/models/ssd_mobilenet.tflite';
  static const String labelsAssetPath = 'assets/labels/labels.txt';
  static const int modelInputSize = 300;
  static const int maxDetections = 10;
  static const double defaultConfidenceThreshold = 0.5;
  static const String appName = 'Chokh';
}
