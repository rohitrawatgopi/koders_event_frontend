import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student/hive/user.hive.dart';
import 'package:student/hivemain.dart';
import 'package:student/network/api_client.dart';

class AuthController extends GetxController {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final isLoading = false.obs;
  final DioClient _dioClient = DioClient();

  // ---------------- Sign Up ----------------
  // ---------------- Sign Up ----------------
  Future<void> signUp() async {
    if (!_validateInputs(isSignUp: true)) return;

    isLoading.value = true;
    try {
      final response = await _dioClient.post(
        "/api/auth/register",
        data: {
          "name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
          "role": "user",
        },
      );

      isLoading.value = false;

      if (response.statusCode == 201) {
        // 1️⃣ Server response se user aur token le lo
        final userData = response.data["user"];
        final token = response.data["token"];

        // 2️⃣ UserModel me token bhi set karke banaye
        final user = UserModel.fromJson(userData, token);

        // 3️⃣ AuthService ka method call karke Hive me save karo
        await AuthService.saveUser(user);

        Get.snackbar(
          "Success",
          "Account created successfully!",
          backgroundColor: Colors.green.shade400,
          colorText: Colors.white,
        );

        // 4️⃣ Signup ke baad home ya bottom screen
        Get.offAllNamed("/bottom");
      } else {
        Get.snackbar(
          "Error",
          response.data['error'] ?? "Failed to create account",
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }

  // ---------------- Login ----------------
  Future<void> login() async {
    if (!_validateInputs()) return;

    isLoading.value = true;
    try {
      final response = await _dioClient.post(
        "/api/auth/login",
        data: {
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
        },
      );

      isLoading.value = false;

      if (response.statusCode == 200) {
        // 1️⃣ Server response se user aur token le lo
        final userData = response.data["user"];
        final token = response.data["token"];

        // 2️⃣ UserModel me token bhi set karke banaye
        final user = UserModel.fromJson(userData, token);
        final userWithToken = UserModel(
          name: user.name,
          email: user.email,
          password: user.password,
          role: user.role,
          token: token,
        );

        // 3️⃣ AuthService ka method call karke Hive me save karo
        await AuthService.saveUser(userWithToken);

        Get.snackbar(
          "Success",
          "Logged in successfully!",
          backgroundColor: Colors.green.shade400,
          colorText: Colors.white,
        );

        Get.offAllNamed("/bottom"); // Login ke baad home screen
      } else {
        Get.snackbar(
          "Error",
          response.data['error'] ?? "Invalid email or password",
          backgroundColor: Colors.red.shade400,
          colorText: Colors.white,
        );
      }
    } catch (e) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        e.toString(),
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
    }
  }

  // ---------------- Validation ----------------
  bool _validateInputs({bool isSignUp = false}) {
    if ((isSignUp && nameController.text.trim().isEmpty) ||
        emailController.text.trim().isEmpty ||
        passwordController.text.trim().isEmpty) {
      Get.snackbar(
        "Error",
        "Please fill all required fields",
        backgroundColor: Colors.red.shade400,
        colorText: Colors.white,
      );
      return false;
    }
    return true;
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    super.onClose();
  }
}
