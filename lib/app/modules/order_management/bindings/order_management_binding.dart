import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import '../controllers/order_management_controller.dart';
import 'package:warehouse_panel/app/services/apiServices/order_api_service.dart';

class OrderManagementBinding extends Bindings {
  @override
  void dependencies() {
    // Register the HTTP client
    Get.lazyPut(() => http.Client());

    // Register the API service with HTTP client dependency
    Get.lazyPut(() => OrderApiService(client: Get.find()));

    // Register the controller with all its dependencies
    Get.lazyPut(() => OrderManagementController(
      orderApiService: Get.find(),
    ));
  }
}
