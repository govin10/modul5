import 'package:get/get.dart';
import 'package:mj_print/core/models/simple_response_model.dart';
import 'package:mj_print/core/models/user_model.dart';
import 'package:mj_print/data/providers/auth_provider.dart';
import 'package:mj_print/core/services/storage_service.dart';

class AuthRepository extends GetxService {
  final AuthProvider _authProvider = Get.find();
  final StorageService _storageService = Get.find();

  Future<SimpleResponseModel> login(String email, String password) async {
    return await _authProvider.login(email, password);
  }

  Future<SimpleResponseModel> register(
    String email, 
    String password, 
    String name,
  ) async {
    return await _authProvider.register(email, password, name);
  }

  Future<void> logout() async {
    await _authProvider.logout();
    await _storageService.removeAuthToken();
  }

  Future<String> getStoredToken() async {
    return _storageService.getAuthToken();
  }

  Future<void> storeToken(String token) async {
    await _storageService.setAuthToken(token);
  }

  Future<UserModel?> getCurrentUser() async {
    try {
      final response = await _authProvider.getUserProfile();
      if (response.success && response.data != null) {
        return UserModel.fromJson(response.data[0]);
      }
      return null;
    } catch (e) {
      return null;
    }
  }

  Future<bool> updateProfile(UserModel user) async {
    final response = await _authProvider.updateUserProfile(user.toJson());
    if (response.success) {
      await _storageService.setUserData(user.toJson().toString());
      return true;
    }
    return false;
  }

  Future<bool> isEmailVerified() async {
    return await _authProvider.isEmailVerified();
  }

  Future<bool> resetPassword(String email) async {
    final response = await _authProvider.resetPassword(email);
    return response.success;
  }

  Future<bool> isLoggedIn() async {
    final token = await getStoredToken();
    return token.isNotEmpty;
  }
}