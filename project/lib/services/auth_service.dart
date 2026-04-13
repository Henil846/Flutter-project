import 'package:flutter/material.dart';

class AuthService extends ChangeNotifier {
  static final AuthService _instance = AuthService._internal();
  factory AuthService() => _instance;
  AuthService._internal();

  bool _isLoggedIn = false;
  String _userName = "Guest";

  final Map<String, String> _registeredUsers = {};
  final Map<String, String> _userNames = {};

  bool get isLoggedIn => _isLoggedIn;
  String get userName => _userName;

  Future<String?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (!_registeredUsers.containsKey(email)) return "User not found. Please Register first.";
    if (_registeredUsers[email] != password) return "Incorrect password.";
    
    _isLoggedIn = true;
    _userName = _userNames[email] ?? "User";
    notifyListeners();
    return null;
  }

  Future<String?> register(String name, String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));
    if (_registeredUsers.containsKey(email)) return "Email already registered. Please Login.";
    
    _registeredUsers[email] = password;
    _userNames[email] = name;
    return null;
  }

  void logout() {
    _isLoggedIn = false;
    _userName = "Guest";
    notifyListeners();
  }
}