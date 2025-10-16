import 'package:get/get.dart';

import '../../../services/apiServices/warehouse_api_service.dart';
import '../warehouse_model.dart';

class WarehouseProfileManagementController extends GetxController {
  //TODO: Implement WarehouseProfileManagementController

  final WarehouseRepository repository;

  final Rx<Warehouse?> warehouse = Rx<Warehouse?>(null);
  final RxList<SubscriptionPlan> availablePlans = <SubscriptionPlan>[].obs;
  final RxBool isLoading = false.obs;
  final RxString errorMessage = ''.obs;

  WarehouseProfileManagementController({required this.repository});

  @override
  void onInit() {
    fetchWarehouseProfile();
    fetchAvailablePlans();
    super.onInit();
  }

  Future<void> fetchWarehouseProfile() async {
    try {
      isLoading.value = true;
      // In a real app, you would get the warehouseId from auth or storage
      final warehouseId = 'a2c6de5f-e669-4c9d-a529-e7f749ac0d1d';
      final profile = await repository.getWarehouseProfile(warehouseId);
      print(profile);
      warehouse.value = profile;
      errorMessage.value = '';
    } catch (e) {
      errorMessage.value = 'Failed to load warehouse profile: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAvailablePlans() async {
    try {
      isLoading.value = true;
      final plans = await repository.getAvailablePlans();
      availablePlans.assignAll(plans);
      print(availablePlans);
      errorMessage.value = '';
    } catch (e) {
      errorMessage.value = 'Failed to load available plans: $e';
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> changeSubscriptionPlan(String newPlan) async {
    try {
      isLoading.value = true;
      if (warehouse.value == null) return;

      await repository.updateSubscriptionPlan(
        warehouseId: warehouse.value!.warehouseId,
        newPlan: newPlan,
      );

      // Refresh the profile after update
      await fetchWarehouseProfile();
      errorMessage.value = '';
    } catch (e) {
      errorMessage.value = 'Failed to update subscription: $e';
    } finally {
      isLoading.value = false;
    }
  }
}
