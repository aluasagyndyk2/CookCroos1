import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class User {
  final String id;
  final String name;
  final String email;

  User({
    required this.id,
    required this.name,
    required this.email,
  });
}

class AuthManager extends ChangeNotifier {
  bool _isLoggedIn = false;
  User? _currentUser;
  final String _storageKey = 'is_logged_in';

  AuthManager() {
    _checkLoginStatus();
  }

  bool get isLoggedIn => _isLoggedIn;
  User? get currentUser => _currentUser;

  Future<void> _checkLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    _isLoggedIn = prefs.getBool(_storageKey) ?? false;
    notifyListeners();
  }

  Future<bool> signIn(String username, String password) async {
    if (username.isNotEmpty && password.isNotEmpty) {
      _isLoggedIn = true;
      _currentUser = User(
        id: '1',
        name: username,
        email: '$username@yummyapp.com',
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_storageKey, true);
      notifyListeners();
      return true;
    }
    return false;
  }

  Future<void> signOut() async {
    _isLoggedIn = false;
    _currentUser = null;

    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_storageKey);
    notifyListeners();
  }
}