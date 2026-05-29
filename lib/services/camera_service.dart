import 'package:camera/camera.dart';

class CameraService {
  CameraController? controller;
  bool _isProcessing = false;

  Future<void> initialize(List<CameraDescription> cameras, {bool useFront = false}) async {
    if (cameras.isEmpty) {
      throw Exception('No cameras found');
    }

    final lensDirection = useFront ? CameraLensDirection.front : CameraLensDirection.back;
    
    final camera = cameras.firstWhere(
      (c) => c.lensDirection == lensDirection,
      orElse: () => cameras.first,
    );

    controller = CameraController(
      camera,
      ResolutionPreset.medium,
      enableAudio: false,
      imageFormatGroup: ImageFormatGroup.yuv420,
    );

    await controller!.initialize();
  }

  void startStream(Function(CameraImage) onFrame) {
    controller?.startImageStream((image) async {
      if (_isProcessing) return;
      _isProcessing = true;
      
      try {
        await onFrame(image);
      } catch (e) {
        print('Error processing frame: $e');
      } finally {
        _isProcessing = false;
      }
    });
  }

  Future<void> dispose() async {
    if (controller?.value.isStreamingImages ?? false) {
      await controller?.stopImageStream();
    }
    await controller?.dispose();
    controller = null;
  }
}
