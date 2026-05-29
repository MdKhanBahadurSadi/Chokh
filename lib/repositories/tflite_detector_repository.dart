import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:tflite_flutter/tflite_flutter.dart';
import 'package:camera/camera.dart';
import 'package:chokh/data/preprocessor.dart';
import 'package:chokh/data/postprocessor.dart';
import 'package:chokh/data/model_loader.dart';
import 'package:chokh/models/detection_result.dart';
import 'package:chokh/repositories/detector_repository.dart';

class TFLiteDetectorRepository implements DetectorRepository {
  Interpreter? _interpreter;
  Uint8List? _modelBytes;
  List<String> _labels = [];

  @override
  Future<void> initialize() async {
    _modelBytes = await ModelLoader().loadModelBytes();
    _labels = await ModelLoader().loadLabels();

    try {
      final options = InterpreterOptions()..addDelegate(GpuDelegate());
      _interpreter = Interpreter.fromBuffer(_modelBytes!, options: options);
    } catch (_) {
      _interpreter = Interpreter.fromBuffer(_modelBytes!);
    }

    if (_interpreter == null) {
      throw Exception('Model not loaded');
    }
  }

  @override
  Future<List<DetectionResult>> detect(CameraImage image, double confidenceThreshold) async {
    if (_modelBytes == null) return [];

    final tensor = Preprocessor.process(image);

    return compute(_detectInIsolate, {
      'input': tensor,
      'modelBytes': _modelBytes,
      'labels': _labels,
      'threshold': confidenceThreshold,
    });
  }

  @override
  void dispose() {
    _interpreter?.close();
  }
}

List<DetectionResult> _detectInIsolate(Map<String, dynamic> args) {
  final input = args['input'];
  final Uint8List modelBytes = args['modelBytes'];
  final List<String> labels = args['labels'];
  final double threshold = args['threshold'];

  final interpreter = Interpreter.fromBuffer(modelBytes);

  var outputBoxes = List.filled(1 * 10 * 4, 0.0).reshape([1, 10, 4]);
  var outputClasses = List.filled(1 * 10, 0.0).reshape([1, 10]);
  var outputScores = List.filled(1 * 10, 0.0).reshape([1, 10]);
  var outputCount = [0.0];

  final outputs = {
    0: outputBoxes,
    1: outputClasses,
    2: outputScores,
    3: outputCount,
  };

  interpreter.runForMultipleInputs([input], outputs);
  interpreter.close();

  return Postprocessor.filter(
    boxes: outputBoxes,
    classes: outputClasses,
    scores: outputScores,
    labels: labels,
    confidenceThreshold: threshold,
  );
}
