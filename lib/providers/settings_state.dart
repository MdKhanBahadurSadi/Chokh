import 'package:flutter/material.dart';
import '../core/constants.dart';
import '../services/preferences_service.dart';

class SettingsState extends ChangeNotifier {
  final PreferencesService _prefs;

  double confidenceThreshold = AppConstants.defaultConfidenceThreshold;
  bool useFrontCamera = false;

  SettingsState(this._prefs);

  Future<void> load() async {
    confidenceThreshold = await _prefs.getConfidenceThreshold();
    useFrontCamera = await _prefs.getUseFrontCamera();
    notifyListeners();
  }

  Future<void> setThreshold(double v) async {
    await _prefs.setConfidenceThreshold(v);
    confidenceThreshold = v;
    notifyListeners();
  }

  Future<void> setUseFrontCamera(bool v) async {
    await _prefs.setUseFrontCamera(v);
    useFrontCamera = v;
    notifyListeners();
  }
}
