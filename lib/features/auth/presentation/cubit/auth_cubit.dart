import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/data/database_helper.dart';
import '../../../../core/services/device_service.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit({
    required this.deviceService,
    required this.databaseHelper,
  }) : super(AuthInitial()) {
    _checkAuthStatus();
  }

  final DeviceService deviceService;
  final DatabaseHelper databaseHelper;

  void _checkAuthStatus() {
    final token = deviceService.authToken;
    if (token != null && token.isNotEmpty) {
      emit(AuthAuthenticated(userId: deviceService.userId ?? ''));
    } else {
      emit(AuthUnauthenticated());
    }
  }

  Future<void> login({
    required String email,
    required String password,
  }) async {
    if (email.isEmpty || password.isEmpty) {
      emit(const AuthError(message: 'Email và mật khẩu không được để trống'));
      return;
    }

    emit(AuthLoading());

    try {
      // Demo credentials – replace with real API call
      await Future.delayed(const Duration(seconds: 1));

      if (email == 'demo@fashion.com' && password == 'demo123') {
        const fakeToken = 'demo_token_12345';
        await deviceService.saveAuthToken(fakeToken);
        await deviceService.saveUserId('user_1');
        emit(const AuthAuthenticated(userId: 'user_1'));
      } else {
        final user = await databaseHelper.getUserByEmail(email);
        if (user != null && user['password_hash'] == _hashPassword(password)) {
          const token = 'local_token_12345';
          await deviceService.saveAuthToken(token);
          await deviceService.saveUserId(user['id'].toString());
          emit(AuthAuthenticated(userId: user['id'].toString()));
        } else {
          emit(const AuthError(message: 'Email hoặc mật khẩu không đúng'));
        }
      }
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> register({
    required String email,
    required String password,
    required String displayName,
  }) async {
    if (email.isEmpty || password.isEmpty || displayName.isEmpty) {
      emit(const AuthError(message: 'Vui lòng điền đầy đủ thông tin'));
      return;
    }

    emit(AuthLoading());

    try {
      await Future.delayed(const Duration(milliseconds: 500));

      final existingUser = await databaseHelper.getUserByEmail(email);
      if (existingUser != null) {
        emit(const AuthError(message: 'Email đã được sử dụng'));
        return;
      }

      await databaseHelper.insertUser({
        'email': email,
        'password_hash': _hashPassword(password),
        'display_name': displayName,
        'created_at': DateTime.now().toIso8601String(),
      });

      await login(email: email, password: password);
    } catch (e) {
      emit(AuthError(message: e.toString()));
    }
  }

  Future<void> logout() async {
    await deviceService.clearAuthToken();
    emit(AuthUnauthenticated());
  }

  String _hashPassword(String password) {
    // Simple hash for demo – use bcrypt or similar in production
    return password.hashCode.toString();
  }
}
