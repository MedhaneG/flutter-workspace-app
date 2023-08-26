import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class LocalStorageService {
  late SharedPreferences _prefs;

  Future<void> init() async { _prefs = await SharedPreferences.getInstance(); }

  Future<void> setString(String key, String value) => _prefs.setString(key, value);
  String? getString(String key) => _prefs.getString(key);

  Future<void> setJson(String key, Map<String, dynamic> data) => _prefs.setString(key, json.encode(data));
  Map<String, dynamic>? getJson(String key) {
    final str = _prefs.getString(key);
    return str != null ? json.decode(str) : null;
  }

  Future<void> setBool(String key, bool value) => _prefs.setBool(key, value);
  bool? getBool(String key) => _prefs.getBool(key);

  Future<void> remove(String key) => _prefs.remove(key);
  Future<void> clear() => _prefs.clear();
}

