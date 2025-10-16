import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/services/apiServices/vehicle_api_service.dart';
import '../vehicle_model.dart';

class VehicleManagementController extends GetxController {
  final VehicleApiService vehicleApiService = VehicleApiService();
  var vehicles = <Vehicle>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var searchQuery = ''.obs;
  String warehouseId = 'a2c6de5f-e669-4c9d-a529-e7f749ac0d1d';

  final List<String> availableVehicleTypes = ['bike', 'van', 'truck'];
  final List<String> availableStatuses = ['available', 'in_use', 'maintenance'];

  List<Vehicle> get filteredVehicles {
    if (searchQuery.isEmpty) return vehicles;

    return vehicles.where((vehicle) {
      final query = searchQuery.toLowerCase();
      return (vehicle.licensePlate?.toLowerCase().contains(query) ?? false) ||
          vehicle.vehicleType.toLowerCase().contains(query) ||
          vehicle.status.toLowerCase().contains(query) ||
          (vehicle.agentId?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchVehicles();
    ever(searchQuery, (_) => vehicles.refresh());
  }

  Future<void> fetchVehicles() async {
    try {
      isLoading(true);
      errorMessage('');
      final List<Vehicle> fetchedVehicles = await vehicleApiService.getVehicles(warehouseId);
      vehicles.value = fetchedVehicles;
    } catch (e) {
      errorMessage('Failed to load vehicles');
      showErrorSnackbar('Failed to load vehicles: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  Future<void> addVehicle(Vehicle vehicle) async {
    try {
      isLoading(true);
      final vehicleData = vehicle.toJson();
      vehicleData.remove('vehicleId'); // Remove ID for new vehicle
      final newVehicle = await vehicleApiService.addVehicle(vehicleData);
      vehicles.add(newVehicle);
      showSuccessSnackbar('Vehicle added successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to add vehicle: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateVehicle(Vehicle vehicle) async {
    try {
      isLoading(true);
      final updatedVehicle = await vehicleApiService.updateVehicle(
          vehicle.vehicleId,
          vehicle.toJson()
      );

      final index = vehicles.indexWhere((v) => v.vehicleId == vehicle.vehicleId);
      if (index != -1) {
        vehicles[index] = updatedVehicle;
        showSuccessSnackbar('Vehicle updated successfully!');
      }
    } catch (e) {
      showErrorSnackbar('Failed to update vehicle: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteVehicle(String vehicleId) async {
    try {
      isLoading(true);
      await vehicleApiService.deleteVehicle(vehicleId);
      vehicles.removeWhere((vehicle) => vehicle.vehicleId == vehicleId);
      showSuccessSnackbar('Vehicle deleted successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to delete vehicle: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  Future<void> assignVehicleToAgent(String vehicleId, String agentId) async {
    try {
      isLoading(true);
      await vehicleApiService.assignVehicleToAgent(vehicleId, agentId);

      // Update local state
      final index = vehicles.indexWhere((v) => v.vehicleId == vehicleId);
      if (index != -1) {
        vehicles[index] = vehicles[index].copyWith(
          agentId: agentId,
          status: 'in_use',
        );
        showSuccessSnackbar('Vehicle assigned successfully!');
      }
    } catch (e) {
      showErrorSnackbar('Failed to assign vehicle: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  Future<void> unassignVehicle(String vehicleId) async {
    try {
      isLoading(true);
      await vehicleApiService.unassignVehicle(vehicleId);

      // Update local state
      final index = vehicles.indexWhere((v) => v.vehicleId == vehicleId);
      if (index != -1) {
        vehicles[index] = vehicles[index].copyWith(
          agentId: null,
          status: 'available',
        );
        showSuccessSnackbar('Vehicle unassigned successfully!');
      }
    } catch (e) {
      showErrorSnackbar('Failed to unassign vehicle: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  // Helper Methods
  void showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  void showErrorSnackbar(String message) {
    Get.snackbar(
      'Error',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red,
      colorText: Colors.white,
      duration: const Duration(seconds: 3),
    );
  }

  String _sanitizeError(dynamic error) {
    // Sanitize error messages before showing to users
    if (error is String) return error;
    return error.toString().replaceAll(RegExp(r'^Exception: '), '');
  }

  // UI Methods
  void showAddEditVehicleDialog({Vehicle? vehicle}) {
    final licensePlateController = TextEditingController(text: vehicle?.licensePlate ?? '');
    final vehicleCapacityController = TextEditingController(text: vehicle?.vehicleCapacity.toString() ?? '');
    final currentLoadController = TextEditingController(text: vehicle?.currentLoad.toString() ?? '0');
    final warehouseIdController = TextEditingController(text: warehouseId);

    final selectedVehicleType = (vehicle?.vehicleType ?? availableVehicleTypes.first).obs;
    final selectedStatus = (vehicle?.status ?? 'available').obs;

    Get.dialog(
      AlertDialog(
        title: Text(vehicle == null ? 'Add New Vehicle' : 'Edit Vehicle'),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: warehouseIdController,
                decoration: const InputDecoration(labelText: 'Warehouse ID'),
                enabled: false,
              ),
              TextField(
                controller: licensePlateController,
                decoration: const InputDecoration(labelText: 'License Plate (optional)'),
              ),
              Obx(() => DropdownButtonFormField<String>(
                value: selectedVehicleType.value,
                items: availableVehicleTypes.map((type) =>
                    DropdownMenuItem(value: type, child: Text(type))
                ).toList(),
                onChanged: (value) => selectedVehicleType.value = value!,
                decoration: const InputDecoration(labelText: 'Vehicle Type'),
              )),
              TextField(
                controller: vehicleCapacityController,
                decoration: const InputDecoration(labelText: 'Capacity'),
                keyboardType: TextInputType.number,
              ),
              TextField(
                controller: currentLoadController,
                decoration: const InputDecoration(labelText: 'Current Load'),
                keyboardType: TextInputType.number,
              ),
              Obx(() => DropdownButtonFormField<String>(
                value: selectedStatus.value,
                items: availableStatuses.map((status) =>
                    DropdownMenuItem(value: status, child: Text(status))
                ).toList(),
                onChanged: (value) {
                  if (value != null) {
                    selectedStatus.value = value; // Update the observable
                  }
                },
                decoration: const InputDecoration(labelText: 'Status'),
              )),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () async {
              if (vehicleCapacityController.text.isEmpty) {
                showErrorSnackbar('Capacity is required');
                return;
              }

              final capacity = double.tryParse(vehicleCapacityController.text);
              if (capacity == null || capacity < 1) {
                showErrorSnackbar('Capacity must be at least 1');
                return;
              }

              final currentLoad = double.tryParse(currentLoadController.text) ?? 0.0;
              if (currentLoad < 0) {
                showErrorSnackbar('Current load cannot be negative');
                return;
              }

              if (currentLoad > capacity) {
                showErrorSnackbar('Current load cannot exceed capacity');
                return;
              }

              final updatedVehicle = Vehicle(
                vehicleId: vehicle?.vehicleId ?? '',
                warehouseId: warehouseId,
                vehicleType: selectedVehicleType.value,
                vehicleCapacity: capacity,
                currentLoad: currentLoad,
                licensePlate: licensePlateController.text.isEmpty
                    ? null
                    : licensePlateController.text,
                status: selectedStatus.value,
                agentId: vehicle?.agentId,
                currentLocation: vehicle?.currentLocation,
                route: vehicle?.route,
                createdAt: vehicle?.createdAt,
                updatedAt: vehicle?.updatedAt,
              );

              if (vehicle == null) {
                await addVehicle(updatedVehicle);
              } else {
                await updateVehicle(updatedVehicle);
              }
              Get.back();
            },
            child: Text(vehicle == null ? 'Add' : 'Update'),
          ),
        ],
      ),
    );
  }

  void showAssignVehicleDialog(Vehicle vehicle) {
    final agentIdController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: Text('Assign Vehicle ${vehicle.licensePlate ?? vehicle.vehicleId}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: agentIdController,
              decoration: const InputDecoration(labelText: 'Agent ID'),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (agentIdController.text.isEmpty) {
                showErrorSnackbar('Agent ID is required');
                return;
              }
              assignVehicleToAgent(vehicle.vehicleId, agentIdController.text);
              Get.back();
            },
            child: const Text('Assign'),
          ),
        ],
      ),
    );
  }

  void showDeleteConfirmationDialog(Vehicle vehicle) {
    Get.dialog(
      AlertDialog(
        title: const Text('Confirm Deletion'),
        content: Text('Delete vehicle ${vehicle.licensePlate ?? vehicle.vehicleId}?'),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              deleteVehicle(vehicle.vehicleId);
              Get.back();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  // New method to update vehicle location
  Future<void> updateVehicleLocation(String vehicleId, Location location) async {
    try {
      isLoading(true);
      // This would call your API service to update the location
      // For now, we'll update the local state
      final index = vehicles.indexWhere((v) => v.vehicleId == vehicleId);
      if (index != -1) {
        vehicles[index] = vehicles[index].copyWith(currentLocation: location);
        showSuccessSnackbar('Location updated successfully!');
      }
    } catch (e) {
      showErrorSnackbar('Failed to update location: ${_sanitizeError(e)}');
    } finally {
      isLoading(false);
    }
  }

  // New method to update vehicle route
  // Future<void> updateVehicleRoute(String vehicleId, Routes route) async {
  //   try {
  //     isLoading(true);
  //     // This would call your API service to update the route
  //     // For now, we'll update the local state
  //     final index = vehicles.indexWhere((v) => v.vehicleId == vehicleId);
  //     if (index != -1) {
  //       vehicles[index] = vehicles[index].copyWith(route: route);
  //       showSuccessSnackbar('Route updated successfully!');
  //     }
  //   } catch (e) {
  //     showErrorSnackbar('Failed to update route: ${_sanitizeError(e)}');
  //   } finally {
  //     isLoading(false);
  //   }
  // }
}