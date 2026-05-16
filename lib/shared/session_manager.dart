// lib/shared/session_manager.dart

import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import '../data/models/user_model.dart';
import 'dart:convert';

class SessionManager {
  static final SessionManager _instance = SessionManager._internal();
  factory SessionManager() => _instance;
  SessionManager._internal();

  final _storage = const FlutterSecureStorage();

  static const _keyToken   = 'auth_token';
  static const _keyUser    = 'auth_user';

  // ── Token ─────────────────────────────────────────────────
  Future<void> saveToken(String token) =>
      _storage.write(key: _keyToken, value: token);

  Future<String?> getToken() => _storage.read(key: _keyToken);

  Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty;
  }

  // ── User ──────────────────────────────────────────────────
  Future<void> saveUser(UserModel user) =>
      _storage.write(key: _keyUser, value: jsonEncode(user.toJson()));

  Future<UserModel?> getUser() async {
    final raw = await _storage.read(key: _keyUser);
    if (raw == null) return null;
    return UserModel.fromJson(jsonDecode(raw));
  }

  // ── Clear ─────────────────────────────────────────────────
  Future<void> clearSession() async {
    await _storage.deleteAll();
  }
}