import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';
import 'package:chokh/services/camera_service.dart';
import 'package:chokh/usecases/run_detection_usecase.dart';
import 'package:chokh/providers/detection_state.dart';
import 'package:chokh/providers/settings_state.dart';
import 'package:chokh/widgets/bbox_painter.dart';
import 'package:chokh/widgets/fps_overlay.dart';
import 'package:chokh/widgets/label_chips.dart';
import 'package:chokh/screens/settings_screen.dart';

class CameraScreen extends StatefulWidget {
  final CameraService cameraService;
  final RunDetectionUseCase useCase;

  const CameraScreen({
    super.key,
    required this.cameraService,
    required this.useCase,
  });

  @override
  State<CameraScreen> createState() => _CameraScreenState();
}

class _CameraScreenState extends State<CameraScreen> {
  @override
  void initState() {
    super.initState();
    widget.cameraService.startStream((image) async {
      final threshold = context.read<SettingsState>().confidenceThreshold;
      final results = await widget.useCase.execute(image, threshold);
      if (mounted) {
        context.read<DetectionState>().update(results);
      }
    });
  }

  @override
  void dispose() {
    widget.cameraService.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // 1. Camera Preview
          SizedBox.expand(
            child: CameraPreview(widget.cameraService.controller!),
          ),
          // 2. Bounding Boxes
          SizedBox.expand(
            child: Consumer<DetectionState>(
              builder: (ctx, state, _) => CustomPaint(
                painter: BBoxPainter(
                  detections: state.results,
                  previewSize: widget.cameraService.controller?.value.previewSize ?? Size.zero,
                ),
              ),
            ),
          ),
          // 3. FPS Overlay
          const Positioned(
            top: 48,
            left: 16,
            child: FpsOverlay(),
          ),
          // 4. Label Chips
          const Positioned(
            bottom: 32,
            left: 16,
            right: 16,
            child: LabelChips(),
          ),
          // 5. Settings Button
          Positioned(
            top: 48,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.settings, color: Colors.white),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const SettingsScreen()),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
