import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

abstract class SharedPrefsFacade {
  static Future<SharedPrefsFacade> create() async {
    final prefs = await SharedPreferences.getInstance();
    return _SharedPrefsFacadeImpl(prefs);
  }

  Future<bool> setData(String key, Object value);
  Future<bool?> getBool(String key);
  Future<double?> getDouble(String key);
  Future<int?> getInt(String key);
  Future<String?> getString(String key);
  Future<Map<String, dynamic>?> getMap(String key);
}

class _SharedPrefsFacadeImpl implements SharedPrefsFacade {
  _SharedPrefsFacadeImpl(this._prefs);
  final SharedPreferences _prefs;

  @override
  Future<bool> setData(String key, Object value) => switch (value) {
    String v => _prefs.setString(key, v),
    int v => _prefs.setInt(key, v),
    bool v => _prefs.setBool(key, v),
    double v => _prefs.setDouble(key, v),
    Map<String, dynamic> v => _prefs.setString(key, jsonEncode(v)),
    _ => throw UnsupportedError('Type ${value.runtimeType} not supported'),
  };

  @override
  Future<bool?> getBool(String key) async => _prefs.getBool(key);

  @override
  Future<double?> getDouble(String key) async => _prefs.getDouble(key);

  @override
  Future<int?> getInt(String key) async => _prefs.getInt(key);

  @override
  Future<String?> getString(String key) async => _prefs.getString(key);

  @override
  Future<Map<String, dynamic>?> getMap(String key) async {
    final raw = _prefs.getString(key);
    if (raw == null || raw.isEmpty) return null;
    final decoded = jsonDecode(raw);
    if (decoded is Map) {
      return Map<String, dynamic>.from(decoded);
    }
    return null; // or throw FormatException
  }
}
