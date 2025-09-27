import 'package:get/get.dart';
import 'package:student/hivemain.dart';

class SplashController extends GetxController {
  @override
  void onInit() {
    super.onInit();
    _checkLogin();
  }

  Future<void> _checkLogin() async {
    await Future.delayed(const Duration(seconds: 2));

    final isLoggedIn = await AuthService.isLoggedIn();
    if (isLoggedIn) {
      final user = await AuthService.getCurrentUser();

      Get.offAllNamed("/bottom");
    } else {
      Get.offAllNamed("/signup");
    }
  }
}
