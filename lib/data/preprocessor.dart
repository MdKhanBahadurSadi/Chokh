import 'dart:typed_data';
import 'package:camera/camera.dart';
import 'package:image/image.dart' as img;

class Preprocessor {
  static List<List<List<List<int>>>> process(CameraImage image) {
    final int width = image.width;
    final int height = image.height;

    final yPlane = image.planes[0].bytes;
    final uPlane = image.planes[1].bytes;
    final vPlane = image.planes[2].bytes;

    final int yRowStride = image.planes[0].bytesPerRow;
    final int uvRowStride = image.planes[1].bytesPerRow;
    final int uvPixelStride = image.planes[1].bytesPerPixel ?? 1;

    final img.Image inputImage = img.Image(width: width, height: height);

    for (int y = 0; y < height; y++) {
      for (int x = 0; x < width; x++) {
        final int yIndex = y * yRowStride + x;
        final int uvIndex = (y ~/ 2) * uvRowStride + (x ~/ 2) * uvPixelStride;

        final int yVal = yPlane[yIndex];
        final int uVal = uPlane[uvIndex];
        final int vVal = vPlane[uvIndex];

        final int r = (yVal + 1.370705 * (vVal - 128)).clamp(0, 255).toInt();
        final int g = (yVal - 0.698001 * (vVal - 128) - 0.337633 * (uVal - 128)).clamp(0, 255).toInt();
        final int b = (yVal + 1.732446 * (uVal - 128)).clamp(0, 255).toInt();

        inputImage.setPixelRgb(x, y, r, g, b);
      }
    }

    final img.Image resizedImage = img.copyResize(inputImage, width: 300, height: 300);

    final List<List<List<List<int>>>> output = List.generate(
      1,
      (_) => List.generate(
        300,
        (y) => List.generate(
          300,
          (x) {
            final pixel = resizedImage.getPixel(x, y);
            return [
              pixel.r.toInt(),
              pixel.g.toInt(),
              pixel.b.toInt(),
            ];
          },
        ),
      ),
    );

    return output;
  }
}
