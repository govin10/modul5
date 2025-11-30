import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app/modules/home/home_view.dart';
import 'app/theme/app_theme.dart';

// ✅ IMPORT SEMUA SERVICES & CONTROLLERS
import 'core/services/auth_service.dart';
import 'core/services/hive_service.dart';
import 'core/services/storage_service.dart';
import 'core/services/supabase_service.dart';
import 'core/services/location_service.dart';
import 'core/services/http_service.dart';
import 'core/services/dio_service.dart';
import 'data/repositories/auth_repository.dart';
import 'data/repositories/product_repository.dart';
import 'data/repositories/order_repository.dart';
import 'data/repositories/location_repository.dart';
import 'data/providers/auth_provider.dart';
import 'data/providers/product_provider.dart';
import 'data/providers/order_provider.dart';
import 'data/providers/location_provider.dart';
import 'app/modules/home/home_controller.dart';
import 'app/modules/catalog/catalog_controller.dart';
import 'app/modules/cart/cart_controller.dart';
import 'app/modules/profile/profile_controller.dart';
import 'app/modules/history/history_controller.dart';
import 'app/modules/settings/settings_controller.dart';
import 'app/modules/order/order_controller.dart';
import 'app/modules/location/location_controller.dart';


// ✅ IMPORT SEMUA VIEWS UNTUK ROUTING
import 'app/modules/auth/auth_view.dart';
import 'app/modules/history/history_view.dart';
import 'app/modules/settings/settings_view.dart';
import 'app/modules/order/order_view.dart';
import 'app/modules/location/location_view.dart';
import 'app/modules/catalog/catalog_view.dart';
import 'app/modules/cart/cart_view.dart';
import 'app/modules/profile/profile_view.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Hive
  await Hive.initFlutter();
  await Hive.openBox('settings');
  await Hive.openBox('cart');
  await Hive.openBox('products');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'MJ Print - Percetakan Digital',
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: HomeView(),
      debugShowCheckedModeBanner: false,
      // ✅ GUNAKAN LAZY LOADING UNTUK BINDINGS
      initialBinding: InitialBindings(),
      // ✅ TAMBAHKAN ROUTES UNTUK SEMUA PAGE
      getPages: [
        GetPage(name: '/', page: () => HomeView()),
        GetPage(name: '/home', page: () => HomeView()),
        GetPage(name: '/auth', page: () => AuthView()),
        GetPage(name: '/catalog', page: () => CatalogView()),
        GetPage(name: '/cart', page: () => CartView()),
        GetPage(name: '/order', page: () => OrderView()),
        GetPage(name: '/history', page: () => HistoryView()),
        GetPage(name: '/profile', page: () => ProfileView()),
        GetPage(name: '/settings', page: () => SettingsView()),
        GetPage(name: '/location', page: () => LocationView()),
      ],
    );
  }
}

class InitialBindings implements Bindings {
  @override
  void dependencies() {
    // ✅ GUNAKAN LAZYPUT UNTUK SEMUA DEPENDENCIES YANG BUTUH INIT
    Get.lazyPut<HiveService>(() => HiveService(), fenix: true);
    Get.lazyPut<StorageService>(() => StorageService(), fenix: true);
    Get.lazyPut<HttpService>(() => HttpService(), fenix: true);
    Get.lazyPut<DioService>(() => DioService(), fenix: true);
    Get.lazyPut<LocationService>(() => LocationService(), fenix: true);
    
    // Supabase
    Get.lazyPut<SupabaseService>(() => SupabaseService(), fenix: true);
    
    // Providers
    Get.lazyPut<AuthProvider>(() => AuthProvider(), fenix: true);
    Get.lazyPut<ProductProvider>(() => ProductProvider(), fenix: true);
    Get.lazyPut<OrderProvider>(() => OrderProvider(), fenix: true);
    Get.lazyPut<LocationProvider>(() => LocationProvider(), fenix: true);
    
    // Repositories
    Get.lazyPut<AuthRepository>(() => AuthRepository(), fenix: true);
    Get.lazyPut<ProductRepository>(() => ProductRepository(), fenix: true);
    Get.lazyPut<OrderRepository>(() => OrderRepository(), fenix: true);
    Get.lazyPut<LocationRepository>(() => LocationRepository(), fenix: true);
    
    // Services yang tergantung repositories
    Get.lazyPut<AuthService>(() => AuthService(), fenix: true);
    
    // ✅ SEMUA CONTROLLERS DENGAN LAZYPUT
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<CatalogController>(() => CatalogController(), fenix: true);
    Get.lazyPut<CartController>(() => CartController(), fenix: true);
    Get.lazyPut<ProfileController>(() => ProfileController(), fenix: true);
    Get.lazyPut<HistoryController>(() => HistoryController(), fenix: true);
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);
    Get.lazyPut<OrderController>(() => OrderController(), fenix: true);
    Get.lazyPut<LocationController>(() => LocationController(), fenix: true);
  }
}