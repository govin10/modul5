import 'package:get/get.dart';
import 'package:mj_print/core/models/user_model.dart';
import 'package:mj_print/data/repositories/auth_repository.dart';

class AuthService extends GetxService {
  final AuthRepository _authRepo = Get.find();
  final Rx<UserModel?> _currentUser = Rx<UserModel?>(null);
  final RxBool isLoggedIn = false.obs;
  final RxString authToken = ''.obs;

  UserModel? get currentUser => _currentUser.value;
  set currentUser(UserModel? user) => _currentUser.value = user;

  Future<void> initialize() async {
    final token = await _authRepo.getStoredToken();
    if (token.isNotEmpty) {
      authToken.value = token;
      isLoggedIn.value = true;

      final user = await _authRepo.getCurrentUser();
      if (user != null) {
        currentUser = user;
      }
    } else {
      isLoggedIn.value = false;
    }
  }

  Future<bool> login(String email, String password) async {
    try {
      final result = await _authRepo.login(email, password);
      
      if (result.success) {
        isLoggedIn.value = true;
        
        // Ambil token dan user dari data response
        if (result.data != null) {
          authToken.value = result.data['token'] ?? '';
          
          if (result.data['user'] != null) {
            currentUser = UserModel.fromJson(result.data['user']);
          }
          
          // Store token
          if (authToken.value.isNotEmpty) {
            await _authRepo.storeToken(authToken.value);
          }
        }
        
        return true;
      }
      
      return false;
    } catch (e) {
      print('Login error: $e');
      return false;
    }
  }

  Future<bool> register(String email, String password, String name) async {
    try {
      final result = await _authRepo.register(email, password, name);
      
      if (result.success) {
        // Setelah register berhasil, langsung login
        return await login(email, password);
      }
      
      return false;
    } catch (e) {
      print('Register error: $e');
      return false;
    }
  }

  Future<void> logout() async {
    try {
      await _authRepo.logout();
    } catch (e) {
      print('Logout error: $e');
    } finally {
      isLoggedIn.value = false;
      authToken.value = '';
      currentUser = null;
      Get.offAllNamed('/');
    }
  }

  Future<bool> updateProfile(Map<String, dynamic> userData) async {
    try {
      final userModel = UserModel(
        id: currentUser?.id ?? '',
        email: userData['email'] ?? currentUser?.email ?? '',
        name: userData['name'] ?? currentUser?.name ?? '',
        phone: userData['phone'] ?? currentUser?.phone,
        address: userData['address'] ?? currentUser?.address,
        avatar: currentUser?.avatar,
        createdAt: currentUser?.createdAt ?? DateTime.now(),
      );

      final result = await _authRepo.updateProfile(userModel);
      
      if (result) {
        // Refresh user data setelah update berhasil
        final user = await _authRepo.getCurrentUser();
        if (user != null) {
          currentUser = user;
        }
        return true;
      }
      
      return false;
    } catch (e) {
      print('Update profile error: $e');
      return false;
    }
  }

  bool get isAuthenticated => isLoggedIn.value && currentUser != null;
}