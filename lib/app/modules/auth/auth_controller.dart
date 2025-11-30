import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mj_print/core/services/auth_service.dart';
import 'package:mj_print/core/utils/helpers.dart';

class AuthController extends GetxController {
  final AuthService _authService = Get.find();

  final RxBool isLoading = false.obs;
  final RxBool isLoginMode = true.obs;
  
  // Form controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final nameController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _checkAuthStatus();
  }

  void _checkAuthStatus() async {
    await _authService.initialize();
    if (_authService.isLoggedIn.value) {
      Get.offAllNamed('/home');
    }
  }

  void toggleAuthMode() {
    isLoginMode.value = !isLoginMode.value;
    clearForm();
  }

  void clearForm() {
    emailController.clear();
    passwordController.clear();
    nameController.clear();
    confirmPasswordController.clear();
  }

  Future<void> login() async {
    if (_validateForm()) {
      isLoading.value = true;
      
      try {
        final success = await _authService.login(
          emailController.text.trim(),
          passwordController.text.trim(),
        );
        
        if (success) {
          Helpers.showSnackbar(
            title: 'Success',
            message: 'Login berhasil!',
          );
          Get.offAllNamed('/home');
        } else {
          Helpers.showSnackbar(
            title: 'Error',
            message: 'Login gagal. Periksa email dan password Anda.',
            backgroundColor: Colors.red,
          );
        }
      } catch (e) {
        Helpers.showSnackbar(
          title: 'Error',
          message: 'Terjadi kesalahan: $e',
          backgroundColor: Colors.red,
        );
      } finally {
        isLoading.value = false;
      }
    }
  }

  Future<void> register() async {
    if (_validateForm()) {
      if (passwordController.text != confirmPasswordController.text) {
        Helpers.showSnackbar(
          title: 'Error',
          message: 'Password dan konfirmasi password tidak cocok',
          backgroundColor: Colors.red,
        );
        return;
      }

      isLoading.value = true;
      
      try {
        final success = await _authService.register(
          emailController.text.trim(),
          passwordController.text.trim(),
          nameController.text.trim(),
        );
        
        if (success) {
          Helpers.showSnackbar(
            title: 'Success',
            message: 'Registrasi berhasil!',
          );
          Get.offAllNamed('/home');
        } else {
          Helpers.showSnackbar(
            title: 'Error',
            message: 'Registrasi gagal. Email mungkin sudah digunakan.',
            backgroundColor: Colors.red,
          );
        }
      } catch (e) {
        Helpers.showSnackbar(
          title: 'Error',
          message: 'Terjadi kesalahan: $e',
          backgroundColor: Colors.red,
        );
      } finally {
        isLoading.value = false;
      }
    }
  }

  bool _validateForm() {
    if (emailController.text.isEmpty || !Helpers.isValidEmail(emailController.text)) {
      Helpers.showSnackbar(
        title: 'Error',
        message: 'Masukkan email yang valid',
        backgroundColor: Colors.red,
      );
      return false;
    }

    if (passwordController.text.isEmpty || passwordController.text.length < 6) {
      Helpers.showSnackbar(
        title: 'Error',
        message: 'Password minimal 6 karakter',
        backgroundColor: Colors.red,
      );
      return false;
    }

    if (!isLoginMode.value) {
      if (nameController.text.isEmpty) {
        Helpers.showSnackbar(
          title: 'Error',
          message: 'Masukkan nama lengkap',
          backgroundColor: Colors.red,
        );
        return false;
      }

      if (confirmPasswordController.text.isEmpty) {
        Helpers.showSnackbar(
          title: 'Error',
          message: 'Konfirmasi password diperlukan',
          backgroundColor: Colors.red,
        );
        return false;
      }
    }

    return true;
  }

  Future<void> logout() async {
    await _authService.logout();
    Get.offAllNamed('/auth');
  }

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    nameController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}