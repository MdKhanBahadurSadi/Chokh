import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'package:provider/provider.dart';

import 'package:chokh/core/theme.dart';
import 'package:chokh/providers/app_state.dart';
import 'package:chokh/providers/settings_state.dart';
import 'package:chokh/providers/detection_state.dart';
import 'package:chokh/services/permission_service.dart';
import 'package:chokh/services/preferences_service.dart';
import 'package:chokh/services/camera_service.dart';
import 'package:chokh/repositories/detector_repository.dart';
import 'package:chokh/repositories/tflite_detector_repository.dart';
import 'package:chokh/usecases/run_detection_usecase.dart';
import 'package:chokh/screens/splash_screen.dart';
import 'package:chokh/screens/camera_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final cameras = await availableCameras();
  
  final permSvc = PermissionService();
  final prefsSvc = PreferencesService();
  final repo = TFLiteDetectorRepository();
  final useCase = RunDetectionUseCase(repo);
  final cameraSvc = CameraService();
  
  await cameraSvc.initialize(cameras);

  runApp(
    MultiProvider(
      providers: [
        Provider<DetectorRepository>.value(value: repo),
        Provider<PermissionService>.value(value: permSvc),
        ChangeNotifierProvider(create: (_) => AppState()),
        ChangeNotifierProvider(create: (_) => SettingsState(prefsSvc)..load()),
        ChangeNotifierProvider(create: (_) => DetectionState()),
      ],
      child: AppInitWrapper(
        repo: repo,
        permSvc: permSvc,
        child: ChokhApp(
          cameraSvc: cameraSvc,
          useCase: useCase,
        ),
      ),
    ),
  );
}

class AppInitWrapper extends StatefulWidget {
  final Widget child;
  final DetectorRepository repo;
  final PermissionService permSvc;

  const AppInitWrapper({
    super.key,
    required this.child,
    required this.repo,
    required this.permSvc,
  });

  @override
  State<AppInitWrapper> createState() => _AppInitWrapperState();
}

class _AppInitWrapperState extends State<AppInitWrapper> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<AppState>().initialize(widget.repo, widget.permSvc);
      }
    });
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

class ChokhApp extends StatelessWidget {
  final CameraService cameraSvc;
  final RunDetectionUseCase useCase;

  const ChokhApp({
    super.key,
    required this.cameraSvc,
    required this.useCase,
  });

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Chokh',
      debugShowCheckedModeBanner: false,
      theme: chokhDarkTheme,
      home: Consumer<AppState>(
        builder: (ctx, appState, _) {
          if (appState.isLoading || !appState.isReady) {
            return const SplashScreen();
          }
          return CameraScreen(
            cameraService: cameraSvc,
            useCase: useCase,
          );
        },
      ),
    );
  }
}
