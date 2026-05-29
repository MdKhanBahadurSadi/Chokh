import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:chokh/core/constants.dart';

class ModelLoader {
  ModelLoader._internal();
  static final ModelLoader _instance = ModelLoader._internal();
  factory ModelLoader() => _instance;

  Uint8List? _modelBytes;
  List<String>? _labels;

  Future<Uint8List> loadModelBytes() async {
    if (_modelBytes != null) return _modelBytes!;

    final ByteData data = await rootBundle.load(AppConstants.modelAssetPath);
    _modelBytes = data.buffer.asUint8List();
    return _modelBytes!;
  }

  Future<List<String>> loadLabels() async {
    if (_labels != null) return _labels!;

    final String data = await rootBundle.loadString(AppConstants.labelsAssetPath);
    _labels = data
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    return _labels!;
  }
}
