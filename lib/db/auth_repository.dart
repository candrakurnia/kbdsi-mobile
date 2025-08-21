import 'package:shared_preferences/shared_preferences.dart';

class AuthRepository {
  final String tokenKey = 'token';
  final String stateKey = 'state';
  final String nameKey = 'name';
  final String refreshTokenKey = 'refreshToken';
  final String tokenExpiredKey = 'tokenExpired';

  Future<bool> isLoggedIn() async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    return pref.getBool(stateKey) ?? false;
  }

  Future<void> setLoggedIn(bool value) async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    await pref.setBool(stateKey, value);
  }

  Future<void> saveToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    await pref.setString(tokenKey, token);
  }

  Future<String?> getToken() async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    return pref.getString(tokenKey);
  }

  Future<void> saveName(String name) async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    await pref.setString(nameKey, name);
  }

  Future<String?> getName() async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    return pref.getString(nameKey);
  }

  Future<void> saveRefreshToken(String refreshToken) async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    await pref.setString(refreshTokenKey, refreshToken);
  }

  Future<String?> getRefreshToken() async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    return pref.getString(refreshTokenKey);
  }

  Future<void> saveTokenExpiry(int expiresInMs) async {
    final pref = await SharedPreferences.getInstance();
    final expiryDate = DateTime.now().add(Duration(milliseconds: expiresInMs));
    await Future.delayed(const Duration(milliseconds: 500));
    await pref.setString(tokenExpiredKey, expiryDate.toIso8601String());
  }

  Future<DateTime?> getTokenExpiry() async {
    final pref = await SharedPreferences.getInstance();
    final expiryString = pref.getString(tokenExpiredKey);
    if (expiryString == null) return null;
    return DateTime.tryParse(expiryString);
  }

  Future<void> clearAll() async {
    final pref = await SharedPreferences.getInstance();
    await Future.delayed(const Duration(milliseconds: 500));
    await pref.clear();
  }
}
