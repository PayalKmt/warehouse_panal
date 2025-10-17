import 'package:get/get.dart';

import '../modules/home/bindings/home_binding.dart';
import '../modules/home/views/home_view.dart';
import '../modules/landing_page/bindings/landing_page_binding.dart';
import '../modules/landing_page/views/landing_page_view.dart';
import '../modules/login_page/bindings/login_page_binding.dart';
import '../modules/login_page/views/login_page_view.dart';
import '../modules/onboardWarehouse/bindings/onboard_warehouse_binding.dart';
import '../modules/onboardWarehouse/views/onboard_warehouse_view.dart';
import '../modules/order_management/bindings/order_management_binding.dart';
import '../modules/order_management/views/order_management_view.dart';
import '../modules/product_management/bindings/product_management_binding.dart';
import '../modules/product_management/views/product_management_view.dart';
import '../modules/promotional_management/bindings/promotional_management_binding.dart';
import '../modules/promotional_management/views/promotional_management_view.dart';
import '../modules/user_role_management/bindings/user_role_management_binding.dart';
import '../modules/user_role_management/views/user_role_management_view.dart';
import '../modules/vehicle_management/bindings/vehicle_management_binding.dart';
import '../modules/vehicle_management/views/vehicle_management_view.dart';
import '../modules/warehouse_profile_management/bindings/warehouse_profile_management_binding.dart';
import '../modules/warehouse_profile_management/views/warehouse_profile_management_view.dart';

part 'app_routes.dart';

class AppPages {
  AppPages._();

  static const INITIAL = Routes.WAREHOUSE_PROFILE_MANAGEMENT;

  static final routes = [
    GetPage(
      name: _Paths.HOME,
      page: () => const HomeView(),
      binding: HomeBinding(),
    ),
    GetPage(
      name: _Paths.PROMOTIONAL_MANAGEMENT,
      page: () => const PromotionalManagementView(),
      binding: PromotionalManagementBinding(),
    ),
    GetPage(
      name: _Paths.USER_ROLE_MANAGEMENT,
      page: () => const UserRoleManagementView(),
      binding: UserRoleManagementBinding(),
    ),
    GetPage(
      name: _Paths.PRODUCT_MANAGEMENT,
      page: () => const ProductManagementView(),
      binding: ProductManagementBinding(),
    ),
    GetPage(
      name: _Paths.VEHICLE_MANAGEMENT,
      page: () => const VehicleManagementView(),
      binding: VehicleManagementBinding(),
    ),
    GetPage(
      name: _Paths.ORDER_MANAGEMENT,
      page: () => const OrderManagementView(),
      binding: OrderManagementBinding(),
    ),
    GetPage(
      name: _Paths.WAREHOUSE_PROFILE_MANAGEMENT,
      page: () => const WarehouseProfileManagementView(),
      binding: WarehouseProfileManagementBinding(),
    ),
    GetPage(
      name: _Paths.LANDING_PAGE,
      page: () => const LandingPageView(),
      binding: LandingPageBinding(),
    ),
    GetPage(
      name: _Paths.LOGIN_PAGE,
      page: () => const LoginPageView(),
      binding: LoginPageBinding(),
    ),
    GetPage(
      name: _Paths.ONBOARD_WAREHOUSE,
      page: () => OnboardWarehouseView(),
      binding: OnboardWarehouseBinding(),
    ),
  ];
}
