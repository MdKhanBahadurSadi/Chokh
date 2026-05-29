import 'package:shared_preferences/shared_preferences.dart';
import 'package:chokh/core/constants.dart';

class PreferencesService {
  PreferencesService._internal();
  static final PreferencesService _instance = PreferencesService._internal();
  factory PreferencesService() => _instance;

  static const String _confidenceKey = 'confidence_threshold';
  static const String _frontCameraKey = 'use_front_camera';

  Future<double> getConfidenceThreshold() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getDouble(_confidenceKey) ?? AppConstants.defaultConfidenceThreshold;
  }

  Future<void> setConfidenceThreshold(double value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setDouble(_confidenceKey, value);
  }

  Future<bool> getUseFrontCamera() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_frontCameraKey) ?? false;
  }

  Future<void> setUseFrontCamera(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_frontCameraKey, value);
  }
}
