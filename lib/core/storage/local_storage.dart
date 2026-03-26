import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  LocalStorage._(this._prefs);

  static Future<LocalStorage> create() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStorage._(prefs);
  }

  final SharedPreferences _prefs;

  static const _loggedInKey = 'auth.loggedIn';
  static const _displayNameKey = 'auth.displayName';
  static const _avatarSeedKey = 'auth.avatarSeed';

  bool get isLoggedIn => _prefs.getBool(_loggedInKey) ?? false;

  String? get displayName => _prefs.getString(_displayNameKey);

  String? get avatarSeed => _prefs.getString(_avatarSeedKey);

  Future<void> saveLogin({
    required String displayName,
    required String avatarSeed,
  }) async {
    await _prefs.setBool(_loggedInKey, true);
    await _prefs.setString(_displayNameKey, displayName);
    await _prefs.setString(_avatarSeedKey, avatarSeed);
  }

  Future<void> clearLogin() async {
    await _prefs.remove(_loggedInKey);
    await _prefs.remove(_displayNameKey);
    await _prefs.remove(_avatarSeedKey);
  }
}
