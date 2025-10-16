import 'package:get/get.dart';

import '../../../services/apiServices/product_api_service.dart';
import '../controllers/product_management_controller.dart';
import 'package:http/http.dart' as http;

class ProductManagementBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<ProductApiService>(() => ProductApiService(client: http.Client()));

    // Initialize the controller with dependencies
    Get.lazyPut<ProductManagementController>(
          () => ProductManagementController(
        productApiService: Get.find<ProductApiService>(),
      ),
      fenix: true, // Allows recreation when needed
    );
  }
}
