import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

/// Simple auth state holder.
class AuthProvider extends ChangeNotifier {
  final AuthService _auth = AuthService();
  UserModel? _user;

  UserModel? get user => _user;
  bool get isLoggedIn => _user != null;

  Future<bool> signIn(String email, String password) async {
    _user = await _auth.signIn(email: email, password: password);
    notifyListeners();
    return true;
  }

  Future<void> signOut() async {
    await _auth.signOut();
    _user = null;
    notifyListeners();
  }
}

