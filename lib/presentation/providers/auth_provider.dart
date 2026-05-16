// ============================================================
// lib/presentation/providers/auth_provider.dart
// ============================================================
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/models/user_model.dart';
import '../../data/services/auth_service.dart';
import '../../shared/session_manager.dart';

// State
class AuthState {
  final UserModel? user;
  final bool isLoading;
  final String? error;
  final bool isLoggedIn;

  const AuthState({
    this.user,
    this.isLoading = false,
    this.error,
    this.isLoggedIn = false,
  });

  AuthState copyWith({
    UserModel? user,
    bool? isLoading,
    String? error,
    bool? isLoggedIn,
  }) =>
      AuthState(
        user: user ?? this.user,
        isLoading: isLoading ?? this.isLoading,
        error: error,
        isLoggedIn: isLoggedIn ?? this.isLoggedIn,
      );
}

// Notifier
class AuthNotifier extends StateNotifier<AuthState> {
  final AuthService _service;
  final SessionManager _session;

  AuthNotifier(this._service, this._session) : super(const AuthState()) {
    _init();
  }

  Future<void> _init() async {
    final loggedIn = await _session.isLoggedIn();
    if (loggedIn) {
      final user = await _session.getUser();
      state = state.copyWith(isLoggedIn: true, user: user);
    }
  }

  Future<bool> login(String email, String password) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final res = await _service.login(email: email, password: password);
      final token = res['token'] ?? res['data']?['token'];
      final userData = res['user'] ?? res['data']?['user'];
      if (token != null) {
        await _session.saveToken(token);
        final user = UserModel.fromJson(userData);
        await _session.saveUser(user);
        state = state.copyWith(isLoggedIn: true, user: user, isLoading: false);
        return true;
      }
      throw Exception('Token tidak ditemukan');
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<bool> register({
    required String name,
    required String email,
    required String password,
    required String passwordConfirmation,
  }) async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      await _service.register(
        name: name,
        email: email,
        password: password,
        passwordConfirmation: passwordConfirmation,
      );
      state = state.copyWith(isLoading: false);
      return true;
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _service.logout();
    } finally {
      await _session.clearSession();
      state = const AuthState();
    }
  }

  Future<void> refreshUser() async {
    try {
      final user = await _service.me();
      await _session.saveUser(user);
      state = state.copyWith(user: user);
    } catch (_) {}
  }
}

// Providers
final authServiceProvider = Provider<AuthService>((ref) => AuthService());
final sessionProvider     = Provider<SessionManager>((ref) => SessionManager());

final authProvider = StateNotifierProvider<AuthNotifier, AuthState>((ref) {
  return AuthNotifier(
    ref.read(authServiceProvider),
    ref.read(sessionProvider),
  );
});

// Convenience selectors
final isLoggedInProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).isLoggedIn;
});

final currentUserProvider = Provider<UserModel?>((ref) {
  return ref.watch(authProvider).user;
});

final isAdminProvider = Provider<bool>((ref) {
  return ref.watch(authProvider).user?.isAdmin ?? false;
});

