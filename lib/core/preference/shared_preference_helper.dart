import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:voca_voca/core/models/translation/country_code_lang.dart';
import 'package:voca_voca/core/models/translation/new_translation_model.dart';

class Preferences {
  static final Preferences _instance = Preferences._internal();
  late FlutterSecureStorage _secureStorage;

  Preferences._internal();

  factory Preferences() {
    return _instance;
  }

  Future<void> init() async {
    _secureStorage = const FlutterSecureStorage();
    await _handleFirstInstall();
  }

  Future<void> _handleFirstInstall() async {
    final prefs = await SharedPreferences.getInstance();
    final firstInstallKey = prefs.getBool('first_install_flag') ?? true;

    if (firstInstallKey == true) {
      await _secureStorage.deleteAll();
      await prefs.clear(); // clear prefs too
      await prefs.setBool('first_install_flag', false);
    }
  }

  // ------------------ ACCESS & REFRESH TOKENS ------------------

  static const _accessTokenKey = 'access_token';
  static const _refreshTokenKey = 'refresh_token';

  Future<void> setAccessToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_accessTokenKey, token);
  }

  Future<String?> getAccessToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_accessTokenKey);
  }

  Future<void> setRefreshToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshTokenKey, token);
  }

  Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshTokenKey);
  }

  Future<void> clearTokens() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_accessTokenKey);
    await prefs.remove(_refreshTokenKey);
  }

  // ------------------ EXISTING SECURE STORAGE GETTERS ------------------

  Future<int> getInt(String key, int value) async {
    final data = await _secureStorage.read(key: key);
    return data != null ? int.tryParse(data) ?? value : value;
  }

  Future<String?> getString(String key, String? value) async {
    final data = await _secureStorage.read(key: key);
    return data ?? value;
  }

  Future<String?> getDataString(String key, String? value) async {
    return await _secureStorage.read(key: key);
  }

  Future<List<String>?> getStringList(String key, List<String>? value) async {
    final data = await _secureStorage.read(key: key);
    if (data == null) return value;
    try {
      return List<String>.from(jsonDecode(data));
    } catch (_) {
      return value;
    }
  }

  Future<bool> getBool(String key, bool value) async {
    final data = await _secureStorage.read(key: key);
    return data != null ? data == 'true' : value;
  }

  Future<double> getDouble(String key, double value) async {
    final data = await _secureStorage.read(key: key);
    return data != null ? double.tryParse(data) ?? value : value;
  }

  Future<CountryCodeLang> getfromCountry(String key) async {
    try {
      final data = await _secureStorage.read(key: key);
      if (data == null || data.isEmpty) {
        throw Exception('No data found for key: $key');
      }
      final jsonData = jsonDecode(data) as Map<String, dynamic>;
      return CountryCodeLang.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load CountryCodeLang: $e');
    }
  }

  Future<CountryCodeLang> getfToCountry(String key) async {
    try {
      final data = await _secureStorage.read(key: key);
      if (data == null || data.isEmpty) {
        throw Exception('No data found for key: $key');
      }
      final jsonData = jsonDecode(data) as Map<String, dynamic>;
      return CountryCodeLang.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load CountryCodeLang: $e');
    }
  }

  Future<NewTranslationData> getSavedWordData(String key) async {
    try {
      final data = await _secureStorage.read(key: key);
      if (data == null || data.isEmpty) {
        throw Exception('No data found for key: $key');
      }
      final jsonData = jsonDecode(data) as Map<String, dynamic>;
      return NewTranslationData.fromJson(jsonData);
    } catch (e) {
      throw Exception('Failed to load SavedWordData: $e');
    }
  }

  // ------------------ SECURE STORAGE SETTERS ------------------

  Future<void> setInt(String key, int value) =>
      _secureStorage.write(key: key, value: value.toString());

  Future<void> setString(String key, String value) =>
      _secureStorage.write(key: key, value: value);

  static const _iOSOptions = IOSOptions(
    accessibility: KeychainAccessibility.first_unlock,
  );

  Future<void> _safeWrite(String key, String value) async {
    try {
      _secureStorage.write(key: key, value: value, iOptions: _iOSOptions);
    } on PlatformException catch (e) {
      if (e.code == '-25299' ||
          (e.message?.contains('already exists') ?? false)) {
        try {
          await _secureStorage.delete(key: key, iOptions: _iOSOptions);
        } catch (_) {}
        await _secureStorage.write(
          key: key,
          value: value,
          iOptions: _iOSOptions,
        );
      } else {
        rethrow;
      }
    }
  }

  Future<void> setStringList(String key, List<String> value) =>
      _secureStorage.write(key: key, value: jsonEncode(value));

  Future<void> setBool(String key, bool value) =>
      _secureStorage.write(key: key, value: value.toString());

  Future<void> setDouble(String key, double value) =>
      _secureStorage.write(key: key, value: value.toString());

  Future<void> setfromCountry(String key, CountryCodeLang value) async {
    await _secureStorage.write(key: key, value: jsonEncode(value.toJson()));
  }

  Future<void> setToCountry(String key, CountryCodeLang value) async {
    await _secureStorage.write(key: key, value: jsonEncode(value.toJson()));
  }

  Future<void> setSavedWordData(String key, NewTranslationData value) async {
    await _secureStorage.write(key: key, value: jsonEncode(value.toJson()));
  }

  // ------------------ REMOVAL ------------------

  Future<bool> remove(String key) async {
    await _secureStorage.delete(key: key);
    return true;
  }

  Future<void> clear() async {
    await _secureStorage.deleteAll();
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
  }
}
