import 'package:get/get.dart';

import '../../../services/apiServices/warehouse_api_service.dart';
import '../controllers/warehouse_profile_management_controller.dart';

class WarehouseProfileManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => WarehouseRepository());
    Get.lazyPut(() => WarehouseProfileManagementController(repository: Get.find()));
  }
}
