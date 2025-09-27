import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:student/hive/user.hive.dart';

class ProfileController extends GetxController {
  Future<void> logout() async {
    // Open the Hive box
    final box = await Hive.openBox<UserModel>('users');

    // Clear all user data
    await box.clear();

    // Navigate to Login screen
    Get.offAllNamed("/login");
  }
}
