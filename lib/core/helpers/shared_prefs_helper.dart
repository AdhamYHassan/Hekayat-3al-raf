import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefsHelper {
  SharedPrefsHelper._();
  static SharedPreferences? _prefs;

  static const String _fcmTokenKey = 'fcm_token';
  static const String _themeKey = 'app_theme_mode';
  static const String _localeKey = 'locale';
  static const String _countryCodesPrefix = 'cached_country_codes_';
  static const String _defaultCountryKey = 'cached_default_country';

  // 1. Initialize SharedPreferences once at startup
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static SharedPreferences? get instance => _prefs;

  // Language Locale preference
  static Future<void> setLocaleCode(String code) async {
    await _prefs?.setString(_localeKey, code);
  }

  static String getLocaleCode() {
    return _prefs?.getString(_localeKey) ?? 'ar';
  }

  static Future<void> setFcmToken(String token) async {
    await _prefs?.setString(_fcmTokenKey, token);
  }

  static Future<String?> getFcmToken() async {
    return _prefs?.getString(_fcmTokenKey);
  }

  static Future<void> clearFcmToken() async {
    await _prefs?.remove(_fcmTokenKey);
  }

  // 5. Theme preference
  static Future<void> setThemeMode(String mode) async {
    await _prefs?.setString(_themeKey, mode);
  }

  static String? getThemeMode() {
    return _prefs?.getString(_themeKey);
  }

  // 6. Cached country codes per locale
  static Future<void> setCountryCodesJson(String langCode, String rawJson) async {
    await _prefs?.setString('$_countryCodesPrefix$langCode', rawJson);
  }

  static String? getCountryCodesJson(String langCode) {
    return _prefs?.getString('$_countryCodesPrefix$langCode');
  }

  static Future<void> setDefaultCountryCode(String code) async {
    await _prefs?.setString(_defaultCountryKey, code);
  }

  static String getDefaultCountryCode() {
    return _prefs?.getString(_defaultCountryKey) ?? 'EG';
  }
}
