import 'package:get/get.dart';
import 'package:mj_print/app/routes/app_routes.dart';
import 'package:mj_print/app/modules/auth/auth_view.dart';
import 'package:mj_print/app/modules/home/home_view.dart';
import 'package:mj_print/app/modules/catalog/catalog_view.dart';
import 'package:mj_print/app/modules/order/order_view.dart';
import 'package:mj_print/app/modules/cart/cart_view.dart';
import 'package:mj_print/app/modules/history/history_view.dart';
import 'package:mj_print/app/modules/profile/profile_view.dart';
import 'package:mj_print/app/modules/settings/settings_view.dart';
import 'package:mj_print/app/modules/location/location_view.dart';


class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.HOME,
      page: () => HomeView(),
      // Hapus binding untuk sementara
    ),
    GetPage(
      name: AppRoutes.AUTH,
      page: () => AuthView(),
      // Hapus binding untuk sementara
    ),
    GetPage(
      name: AppRoutes.CATALOG,
      page: () => CatalogView(),
      // Hapus binding untuk sementara
    ),
    GetPage(
      name: AppRoutes.ORDER,
      page: () => OrderView(),
    ),
    GetPage(
      name: AppRoutes.CART,
      page: () => CartView(),
      // Hapus binding untuk sementara
    ),
    GetPage(
      name: AppRoutes.HISTORY,
      page: () => HistoryView(),
    ),
    GetPage(
      name: AppRoutes.PROFILE,
      page: () => ProfileView(),
    ),
    GetPage(
      name: AppRoutes.SETTINGS,
      page: () => SettingsView(),
    ),
    GetPage(
      name: AppRoutes.LOCATION,
      page: () => LocationView(),
      // Hapus binding untuk sementara
    ),
  ];
}