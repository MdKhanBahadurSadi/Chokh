# Chokh (চোখ) 👁️
**Chokh** (Bengali for "Eye") is a high-performance Flutter application designed for real-time object detection. It leverages the power of **TensorFlow Lite** and **MobileNet SSD** to identify and track 80+ classes of objects instantly through your device's camera.

The project is built with a focus on efficiency, utilizing advanced Flutter techniques like background isolates for inference and GPU acceleration to ensure a smooth, high-FPS user experience.

## 🚀 Key Features
- **Real-time Detection:** Live object tracking with low latency.
- **Optimized Performance:** 
  - **Asynchronous Inference:** Inference is offloaded to a background thread (Dart Isolate) using `compute` to prevent UI jank.
  - **GPU Acceleration:** Uses TFLite GPU delegates for hardware-accelerated processing.
- **Custom UI Overlays:**
  - Dynamic Bounding Boxes with custom-colored labels.
  - Real-time FPS and object count monitor.
  - Interactive Label Chips for quick detection overviews.
- **User Control:** 
  - Adjustable confidence thresholds.
  - Front/Back camera toggle.
  - Persistent settings via `SharedPreferences`.
- **Clean Architecture:** Follows a modular structure with Repositories, Use Cases, and Provider-based State Management.

## 🛠️ Tech Stack
- **Framework:** [Flutter](https://flutter.dev)
- **AI Engine:** [TensorFlow Lite (tflite_flutter)](https://pub.dev/packages/tflite_flutter)
- **State Management:** [Provider](https://pub.dev/packages/provider)
- **Imaging:** [Camera](https://pub.dev/packages/camera) & [Image](https://pub.dev/packages/image) (YUV420 to RGB conversion)
- **Model:** SSD MobileNet v2 (COCO dataset)

## 📁 Project Structure
lib/
├── core/           # App constants and theme definitions
├── data/           # Model loading, Preprocessing (YUV->RGB), and Postprocessing
├── models/         # Domain models (DetectionResult)
├── providers/      # State management (App, Detection, and Settings)
├── repositories/   # TFLite implementation and Hardware acceleration logic
├── screens/        # Splash, Main Camera view, and Settings
├── services/       # Camera, Permissions, and Preferences services
├── usecases/       # Clean architecture boundaries
└── widgets/        # Custom painters and UI components

## 🚦 Getting Started

### Prerequisites
- Flutter SDK (>= 3.0.0)
- An Android or iOS device (Camera required)

### Setup
1. **Clone the repo:**
   ```bash
   git clone https://github.com/MdKhanBahadurSadi/Chokh.git
   ```
2. **Download the Model:**
   Download the [SSD MobileNet v1 Quantized model](https://storage.googleapis.com/download.tensorflow.org/models/tflite/coco_ssd_mobilenet_v1_1.0_quant_2018_06_29.zip), rename `detect.tflite` to `ssd_mobilenet.tflite`, and place it in `assets/models/`.
3. **Install Dependencies:**
   ```bash
   flutter pub get
   ```
4. **Run the App:**
   ```bash
   flutter run --release
   ```

## ⚖️ License
This project is licensed under the MIT License - see the LICENSE file for details.
