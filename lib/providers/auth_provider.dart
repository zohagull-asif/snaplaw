import 'package:flutter/material.dart';

class AuthProvider with ChangeNotifier {
  // In-memory storage for registered users
  final List<Map<String, dynamic>> _users = [];

  // Current logged-in user
  Map<String, dynamic>? _currentUser;

  Map<String, dynamic>? get currentUser => _currentUser;
  bool get isLoggedIn => _currentUser != null;
  String? get userRole => _currentUser?['role'];

  // Sign up a new user
  Future<bool> signup({
    required String email,
    required String password,
    required String fullName,
    required String phone,
    required String role,
    String? cnic,
    String? expertise,
  }) async {
    // Check if email already exists
    final existingUser = _users.firstWhere(
      (user) => user['email'] == email,
      orElse: () => {},
    );

    if (existingUser.isNotEmpty) {
      return false; // Email already exists
    }

    // Create new user
    final newUser = {
      'email': email,
      'password': password,
      'fullName': fullName,
      'phone': phone,
      'role': role,
      'cnic': cnic,
      'expertise': expertise,
      'createdAt': DateTime.now().toString(),
    };

    _users.add(newUser);
    _currentUser = newUser;
    notifyListeners();
    return true;
  }

  // Check if an account with the given email exists
  // Returns the user data if exists, null otherwise
  Map<String, dynamic>? getUserByEmail(String email) {
    final user = _users.firstWhere(
      (user) => user['email'] == email,
      orElse: () => {},
    );
    return user.isEmpty ? null : user;
  }

  // Login existing user
  Future<bool> login(String email, String password) async {
    try {
      final user = _users.firstWhere(
        (user) => user['email'] == email && user['password'] == password,
        orElse: () => {},
      );

      if (user.isEmpty) {
        return false; // Invalid credentials
      }

      _currentUser = user;
      notifyListeners();
      return true;
    } catch (e) {
      return false;
    }
  }

  // Logout
  Future<void> logout() async {
    _currentUser = null;
    notifyListeners();
  }

  // Get all users (for debugging)
  List<Map<String, dynamic>> get allUsers => _users;
}
