import 'package:get/get.dart';

import '../../../services/apiServices/user_api_service.dart';
import '../controllers/user_role_management_controller.dart';
import 'package:http/http.dart' as http;

class UserRoleManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => UserApiService(client: http.Client()));
    Get.lazyPut(() => UserRoleManagementController(userApiService: Get.find()));
  }
}
