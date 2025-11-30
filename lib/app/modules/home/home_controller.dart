import 'package:get/get.dart';
import 'package:mj_print/core/services/auth_service.dart';
import 'package:mj_print/core/services/hive_service.dart';

class HomeController extends GetxController {
  final AuthService _authService = Get.find();
  final HiveService _hiveService = Get.find();

  final RxInt currentIndex = 0.obs;
  final RxString appTitle = 'MJ Print'.obs;

  // User info
  String get userName => _authService.currentUser?.name ?? 'Customer';
  String get userEmail => _authService.currentUser?.email ?? '';

  // Cart info
  int get cartItemCount => _hiveService.cartItemCount;
  double get cartTotal => _hiveService.cartTotal;

  @override
  void onInit() {
    super.onInit();
    _updateAppTitle();
  }

  void changeTabIndex(int index) {
    currentIndex.value = index;
    _updateAppTitle();
  }

  void _updateAppTitle() {
    switch (currentIndex.value) {
      case 0:
        appTitle.value = 'MJ Print';
        break;
      case 1:
        appTitle.value = 'Katalog';
        break;
      case 2:
        appTitle.value = 'Keranjang';
        break;
      case 3:
        appTitle.value = 'Profil';
        break;
    }
  }

  void navigateToCart() {
    currentIndex.value = 2;
    _updateAppTitle();
  }

  void navigateToProfile() {
    currentIndex.value = 3;
    _updateAppTitle();
  }

  void logout() {
    _authService.logout();
    Get.offAllNamed('/auth');
  }
}