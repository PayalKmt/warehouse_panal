import 'package:get/get.dart';

import '../controllers/promotional_management_controller.dart';

class PromotionalManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<PromotionalManagementController>(
      () => PromotionalManagementController(),
    );
  }
}
