import 'package:camera/camera.dart';
import 'package:chokh/models/detection_result.dart';
import 'package:chokh/repositories/detector_repository.dart';

class RunDetectionUseCase {
  final DetectorRepository repository;

  RunDetectionUseCase(this.repository);

  Future<List<DetectionResult>> execute(CameraImage image, double confidenceThreshold) async {
    return await repository.detect(image, confidenceThreshold);
  }
}
