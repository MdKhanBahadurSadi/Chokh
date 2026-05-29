import 'package:flutter/material.dart';
import '../repositories/detector_repository.dart';
import '../services/permission_service.dart';

class AppState extends ChangeNotifier {
  bool isLoading = true;
  String? errorMessage;
  bool isReady = false;

  Future<void> initialize(DetectorRepository repo, PermissionService permSvc) async {
    isLoading = true;
    errorMessage = null;
    notifyListeners();

    try {
      final hasPermission = await permSvc.requestCameraPermission();
      if (!hasPermission) {
        errorMessage = 'Camera permission denied';
        isLoading = false;
        notifyListeners();
        return;
      }

      await repo.initialize();
      isReady = true;
      isLoading = false;
      notifyListeners();
    } catch (e) {
      errorMessage = e.toString();
      isLoading = false;
      notifyListeners();
    }
  }
}
