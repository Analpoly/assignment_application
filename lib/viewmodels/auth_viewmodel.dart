import 'package:flutter/material.dart';
import '../services/firebase_service.dart';

class AuthViewModel extends ChangeNotifier {
  final FirebaseService _service = FirebaseService();
  bool isAuthenticated = false;
  bool isLoading = false;
  String? error;

  Future<void> tryAutoLogin() async {
    final user = _service.currentUser;
    isAuthenticated = user != null;
    notifyListeners();
  }

  Future<void> login(String email, String password) async {
  isLoading = true;
  error = null;
  notifyListeners();

  try {
    await _service.signIn(email, password);
    isAuthenticated = true;
  } catch (e) {
    error = e.toString();
    isAuthenticated = false;
  }

  isLoading = false;
  notifyListeners();
}


  Future<void> logout() async {
    await _service.signOut();
    isAuthenticated = false;
    notifyListeners();
  }
}
