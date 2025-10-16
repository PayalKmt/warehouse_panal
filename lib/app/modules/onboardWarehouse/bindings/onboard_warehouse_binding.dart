import 'package:get/get.dart';

import '../controllers/onboard_warehouse_controller.dart';
import '../controllers/subscription_plan_controller.dart';
import '../controllers/user_assignment_controller.dart';
import '../controllers/warehouse_details_controller.dart';

class OnboardWarehouseBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<OnboardWarehouseController>(
          () => OnboardWarehouseController(),
    );
    Get.lazyPut<WarehouseDetailsController>(
          () => WarehouseDetailsController(),
    );
    Get.lazyPut<SubscriptionPlanController>(
          () => SubscriptionPlanController(),
    );
    Get.lazyPut<UserAssignmentController>(
          () => UserAssignmentController(),
    );
  }
}
