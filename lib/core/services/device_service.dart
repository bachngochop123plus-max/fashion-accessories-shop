import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeviceService {
  DeviceService({SharedPreferences? prefs}) : _prefs = prefs;

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  SharedPreferences get prefs {
    if (_prefs == null) {
      throw StateError('DeviceService not initialized. Call init() first.');
    }
    return _prefs!;
  }

  // --- Location ---

  Future<bool> hasLocationPermission() async {
    final permission = await Geolocator.checkPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<bool> requestLocationPermission() async {
    final permission = await Geolocator.requestPermission();
    return permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse;
  }

  Future<Position?> getCurrentPosition() async {
    final hasPermission = await hasLocationPermission();
    if (!hasPermission) {
      final granted = await requestLocationPermission();
      if (!granted) return null;
    }
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (_) {
      return null;
    }
  }

  Future<bool> isLocationServiceEnabled() async {
    return Geolocator.isLocationServiceEnabled();
  }

  // --- Shared Preferences ---

  Future<bool> setBool(String key, bool value) async {
    return prefs.setBool(key, value);
  }

  bool? getBool(String key) => prefs.getBool(key);

  Future<bool> setString(String key, String value) async {
    return prefs.setString(key, value);
  }

  String? getString(String key) => prefs.getString(key);

  Future<bool> setInt(String key, int value) async {
    return prefs.setInt(key, value);
  }

  int? getInt(String key) => prefs.getInt(key);

  Future<bool> remove(String key) async {
    return prefs.remove(key);
  }

  Future<bool> clear() async {
    return prefs.clear();
  }

  // --- App-specific preferences ---

  static const String _keyAuthToken = 'auth_token';
  static const String _keyUserId = 'user_id';
  static const String _keyThemeMode = 'theme_mode';
  static const String _keyOnboardingDone = 'onboarding_done';

  String? get authToken => getString(_keyAuthToken);

  Future<void> saveAuthToken(String token) async {
    await setString(_keyAuthToken, token);
  }

  Future<void> clearAuthToken() async {
    await remove(_keyAuthToken);
  }

  String? get userId => getString(_keyUserId);

  Future<void> saveUserId(String id) async {
    await setString(_keyUserId, id);
  }

  bool get onboardingDone => getBool(_keyOnboardingDone) ?? false;

  Future<void> setOnboardingDone() async {
    await setBool(_keyOnboardingDone, true);
  }

  String get themeMode => getString(_keyThemeMode) ?? 'light';

  Future<void> saveThemeMode(String mode) async {
    await setString(_keyThemeMode, mode);
  }
}
