import 'dart:async';
import '../models/user.dart';

/// Dummy auth service to be replaced with real API.
class AuthService {
  Future<UserModel> signIn({required String email, required String password}) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return UserModel.student(id: 'u1', name: 'Alex Student', email: email);
  }

  Future<void> signOut() async {
    await Future.delayed(const Duration(milliseconds: 200));
  }
}

