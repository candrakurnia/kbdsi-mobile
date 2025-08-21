import 'package:flutter/material.dart';
import 'package:kbdsi_mobile/db/auth_repository.dart';

class AuthProvider extends ChangeNotifier {
  final AuthRepository authRepository;

  bool _isLoggedIn = false;
  String? _token;
  String? _name;
  String? _refreshToken;
  // int? _expToken;

  bool get isLoggedIn => _isLoggedIn;
  String? get token => _token;
  String? get name => _name;
  String? get refreshToken => _refreshToken;
  // int? get tokenExp => _expToken;

  AuthProvider({required this.authRepository}) {
    _loadAuthState();
  }

  Future<void> _loadAuthState() async {
    _isLoggedIn = await authRepository.isLoggedIn();
    _token = await authRepository.getToken();
    _name = await authRepository.getName();
    _refreshToken = await authRepository.getRefreshToken();
    // _expToken = await authRepository.getTokenExpiry;
    notifyListeners();
  }

  Future<void> login(String token, String name, String refreshToken, int expiredIn) async {
    await authRepository.setLoggedIn(true);
    await authRepository.saveToken(token);
    await authRepository.saveName(name);
    await authRepository.saveRefreshToken(refreshToken);
    await authRepository.saveTokenExpiry(expiredIn);
    _isLoggedIn = true;
    _token = token;
    _name = name;
    _refreshToken = refreshToken;
    notifyListeners();
  }

  Future<void> logout() async {
    await authRepository.clearAll();
    _isLoggedIn = false;
    _token = null;
    _name = null;
    _refreshToken = null;
    notifyListeners();
  }
}
