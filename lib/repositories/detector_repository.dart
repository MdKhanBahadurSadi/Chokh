import 'package:camera/camera.dart';
import 'package:chokh/models/detection_result.dart';

abstract class DetectorRepository {
  Future<void> initialize();
  Future<List<DetectionResult>> detect(CameraImage image, double confidenceThreshold);
  void dispose();
}
