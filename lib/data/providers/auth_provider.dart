import 'package:get/get.dart';
import 'package:mj_print/core/services/supabase_service.dart';
import 'package:mj_print/core/models/simple_response_model.dart';

class AuthProvider extends GetxService {
  final SupabaseService _supabaseService = Get.find();

  Future<SimpleResponseModel> login(String email, String password) async {
    final result = await _supabaseService.signIn(email, password);
    // ✅ PERBAIKAN: Pastikan result adalah Map
    return SimpleResponseModel.fromJson(result as Map<String, dynamic>);
  }

  Future<SimpleResponseModel> register(
      String email, String password, String name) async {
    final result = await _supabaseService.signUp(email, password);
    // ✅ PERBAIKAN: Pastikan result adalah Map
    return SimpleResponseModel.fromJson(result as Map<String, dynamic>);
  }

  Future<void> logout() async {
    await _supabaseService.signOut();
  }

  Future<SimpleResponseModel> updateUserProfile(
      Map<String, dynamic> data) async {
    try {
      final user = _supabaseService.currentUser;
      if (user != null) {
        final result = await _supabaseService.updateData(
          'profiles',
          user.id,
          data,
        );
        // ✅ PERBAIKAN: Pastikan result adalah Map
        return SimpleResponseModel.fromJson(result as Map<String, dynamic>);
      }
      return SimpleResponseModel(
        success: false,
        message: 'User not found',
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<SimpleResponseModel> getUserProfile() async {
    try {
      final user = _supabaseService.currentUser;
      if (user != null) {
        final result = await _supabaseService.getData(
          'profiles',
          filter: user.id,
        );
        // ✅ PERBAIKAN: Pastikan result adalah Map
        return SimpleResponseModel.fromJson(result as Map<String, dynamic>);
      }
      return SimpleResponseModel(
        success: false,
        message: 'User not found',
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }

  Future<bool> isEmailVerified() async {
    final user = _supabaseService.currentUser;
    return user?.emailConfirmedAt != null;
  }

  Future<SimpleResponseModel> resetPassword(String email) async {
    try {
      await _supabaseService.client.auth.resetPasswordForEmail(email);
      return SimpleResponseModel(
        success: true,
        message: 'Password reset email sent',
      );
    } catch (e) {
      return SimpleResponseModel(
        success: false,
        message: e.toString(),
      );
    }
  }
}