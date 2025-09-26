import 'dart:convert';
import 'package:crypto/crypto.dart';
import '../models/user_model.dart';
import 'hive_services.dart';

class AuthService {
  static User? _currentUser;

  static User? get currentUser => _currentUser;

  static Future<bool> register(String email, String password, String name, [String? profileImage]) async {
    try {
      // Check if user already exists
      final existingUsers = HiveService.getAllUsers();
      if (existingUsers.any((user) => user.email == email)) {
        return false; // User already exists
      }

      // Hash password
      final hashedPassword = _hashPassword(password);

      // Create new user
      final user = User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        email: email,
        password: hashedPassword,
        name: name,
        profileImage: profileImage,
      );

      await HiveService.saveUser(user);
      _currentUser = user;
      return true;
    } catch (e) {
      print('Registration error: $e');
      return false;
    }
  }

  static Future<bool> login(String email, String password) async {
    final hashedPassword = _hashPassword(password);
    final users = HiveService.getAllUsers();

    final user = users.firstWhere(
      (u) => u.email == email && u.password == hashedPassword,
      orElse: () => User(id: '', email: '', password: '', name: ''),
    );

    if (user.id.isNotEmpty) {
      _currentUser = user;
      return true;
    }
    return false;
  }

  static void logout() {
    _currentUser = null;
  }

  static Future<bool> resetPassword(String email, String newPassword) async {
    try {
      final users = HiveService.getAllUsers();
      final userIndex = users.indexWhere((u) => u.email == email);

      if (userIndex == -1) {
        return false; // User not found
      }

      final user = users[userIndex];
      final hashedPassword = _hashPassword(newPassword);

      final updatedUser = User(
        id: user.id,
        email: user.email,
        password: hashedPassword,
        name: user.name,
        profileImage: user.profileImage,
      );

      await HiveService.saveUser(updatedUser);
      return true;
    } catch (e) {
      print('Password reset error: $e');
      return false;
    }
  }

  static String _hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
}
