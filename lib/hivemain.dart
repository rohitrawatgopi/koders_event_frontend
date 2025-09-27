import 'package:hive/hive.dart';
import 'package:student/hive/user.hive.dart';

class AuthService {
  static const String _boxName = 'users';
  static const String _currentUserKey = 'currentUser';

  /// Save logged-in user
  static Future<void> saveUser(UserModel user) async {
    final box = await Hive.openBox<UserModel>(_boxName);
    await box.put(_currentUserKey, user);
  }

  /// Get current logged-in user
  static Future<UserModel?> getCurrentUser() async {
    final box = await Hive.openBox<UserModel>(_boxName);
    return box.get(_currentUserKey);
  }

  /// Check if user is logged in
  static Future<bool> isLoggedIn() async {
    final user = await getCurrentUser();
    return user != null;
  }

  /// Get current token for requests
  static Future<String?> getToken() async {
    final user = await getCurrentUser();
    return user?.token; // assuming your UserModel has token field
  }

  /// Logout user
  static Future<void> logout() async {
    final box = await Hive.openBox<UserModel>(_boxName);
    await box.delete(_currentUserKey);
  }
}
