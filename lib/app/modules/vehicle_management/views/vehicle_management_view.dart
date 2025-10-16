import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/app_bar_section.dart';
import 'package:warehouse_panel/app/modules/app_drawer.dart';
import '../controllers/vehicle_management_controller.dart';
// import '../vehicle_model.dart';

class VehicleManagementView extends GetView<VehicleManagementController> {
  const VehicleManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: const AppBarSection(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Warehouse Vehicle Management',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => controller.showAddEditVehicleDialog(),
                          icon: const Icon(Icons.add),
                          label: const Text('Add New Vehicle'),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: TextField(
                        onChanged: (value) =>
                        controller.searchQuery.value = value,
                        decoration: InputDecoration(
                          labelText: 'Search Vehicles',
                          hintText:
                          'Search by license plate, type, status, or agent ID',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                        ),
                      ),
                    ),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (controller.errorMessage.isNotEmpty) {
                        return Center(
                            child: Text(
                              'Error: ${controller.errorMessage.value}',
                              style: const TextStyle(color: Colors.red),
                            ));
                      } else if (controller.vehicles.isEmpty) {
                        return const Center(child: Text('No vehicles found.'));
                      } else {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: 1300, // Increased width for additional columns
                            child: DataTable(
                              columnSpacing: 20,
                              dataRowMaxHeight: 70,
                              dataRowMinHeight: 60,
                              headingRowColor:
                              WidgetStateProperty.all(Colors.grey[100]),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              columns: const [
                                DataColumn(
                                    label: Text('License Plate',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Type',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Capacity',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Current Load',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Load %',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Status',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                // DataColumn(
                                //     label: Text('Location',
                                //         style: TextStyle(
                                //             fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Assigned Agent',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Actions',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                              ],
                              rows: controller.filteredVehicles.map((vehicle) {
                                final loadPercentage = vehicle.vehicleCapacity > 0
                                    ? (vehicle.currentLoad / vehicle.vehicleCapacity * 100)
                                    : 0;

                                return DataRow(
                                  cells: [
                                    DataCell(Text(vehicle.licensePlate ?? 'N/A')),
                                    DataCell(Text(vehicle.vehicleType.toUpperCase())),
                                    DataCell(Text(vehicle.vehicleCapacity.toStringAsFixed(1))),
                                    DataCell(Text(vehicle.currentLoad.toStringAsFixed(1))),
                                    DataCell(
                                      Stack(
                                        children: [
                                          LinearProgressIndicator(
                                            value: loadPercentage / 100,
                                            backgroundColor: Colors.grey[300],
                                            valueColor: AlwaysStoppedAnimation<Color>(
                                              _getLoadColor(loadPercentage.toDouble()),
                                            ),
                                            minHeight: 20,
                                            borderRadius: BorderRadius.circular(4),
                                          ),
                                          Positioned.fill(
                                            child: Center(
                                              child: Text(
                                                '${loadPercentage.toStringAsFixed(0)}%',
                                                style: TextStyle(
                                                  color: loadPercentage > 50 ? Colors.white : Colors.black,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: _getVehicleStatusColor(
                                              vehicle.status),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          vehicle.status.replaceAll('_', ' ').toUpperCase(),
                                          style: const TextStyle(
                                              color: Colors.white, fontSize: 10),
                                        ),
                                      ),
                                    ),
                                    // DataCell(
                                    //   vehicle.currentLocation != null
                                    //       ? Tooltip(
                                    //     message: 'Lat: ${vehicle.currentLocation!.latitude.toStringAsFixed(4)}\nLng: ${vehicle.currentLocation!.longitude.toStringAsFixed(4)}',
                                    //     child: const Icon(Icons.location_on, color: Colors.blue, size: 20),
                                    //   )
                                    //       : const Icon(Icons.location_off, color: Colors.grey, size: 20),
                                    // ),
                                    DataCell(
                                      (vehicle.agentId != null && vehicle.agentId!.isNotEmpty)
                                          ? Tooltip(
                                        message: vehicle.agentId!,
                                        child: const Icon(Icons.person, color: Colors.green, size: 20),
                                      )
                                          : const Text('Unassigned', style: TextStyle(color: Colors.grey)),
                                    ),
                                    DataCell(Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.blue, size: 20),
                                          onPressed: () => controller
                                              .showAddEditVehicleDialog(
                                              vehicle: vehicle),
                                          tooltip: 'Edit Vehicle',
                                        ),
                                        if (vehicle.agentId == null || vehicle.agentId!.isEmpty)
                                          IconButton(
                                            icon: const Icon(Icons.person_add,
                                                color: Colors.green, size: 20),
                                            onPressed: () => controller
                                                .showAssignVehicleDialog(vehicle),
                                            tooltip: 'Assign to Agent',
                                          )
                                        else
                                          IconButton(
                                            icon: const Icon(Icons.person_remove,
                                                color: Colors.orange, size: 20),
                                            onPressed: () => controller
                                                .unassignVehicle(vehicle.vehicleId),
                                            tooltip: 'Unassign Agent',
                                          ),
                                        // if (vehicle.currentLocation == null)
                                        //   IconButton(
                                        //     icon: const Icon(Icons.location_on,
                                        //         color: Colors.purple, size: 20),
                                        //     onPressed: () => _showUpdateLocationDialog(vehicle),
                                        //     tooltip: 'Set Location',
                                        //   ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red, size: 20),
                                          onPressed: () => controller
                                              .showDeleteConfirmationDialog(
                                              vehicle),
                                          tooltip: 'Delete Vehicle',
                                        ),
                                      ],
                                    )),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      }
                    }),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getVehicleStatusColor(String status) {
    switch (status) {
      case 'available':
        return Colors.green;
      case 'in_use':
        return Colors.blue;
      case 'maintenance':
        return Colors.orange;
      default:
        return Colors.grey;
    }
  }

  Color _getLoadColor(double percentage) {
    if (percentage < 50) return Colors.green;
    if (percentage < 75) return Colors.orange;
    return Colors.red;
  }

  // void _showUpdateLocationDialog(Vehicle vehicle) {
  //   final latController = TextEditingController();
  //   final lngController = TextEditingController();
  //
  //   Get.dialog(
  //     AlertDialog(
  //       title: Text('Update Location for ${vehicle.licensePlate ?? vehicle.vehicleId}'),
  //       content: Column(
  //         mainAxisSize: MainAxisSize.min,
  //         children: [
  //           TextField(
  //             controller: latController,
  //             decoration: const InputDecoration(labelText: 'Latitude'),
  //             keyboardType: TextInputType.numberWithOptions(decimal: true),
  //           ),
  //           TextField(
  //             controller: lngController,
  //             decoration: const InputDecoration(labelText: 'Longitude'),
  //             keyboardType: TextInputType.numberWithOptions(decimal: true),
  //           ),
  //         ],
  //       ),
  //       actions: [
  //         TextButton(onPressed: Get.back, child: const Text('Cancel')),
  //         ElevatedButton(
  //           onPressed: () {
  //             final lat = double.tryParse(latController.text);
  //             final lng = double.tryParse(lngController.text);
  //
  //             if (lat == null || lng == null) {
  //               controller.showErrorSnackbar('Please enter valid coordinates');
  //               return;
  //             }
  //
  //             if (lat < -90 || lat > 90) {
  //               controller.showErrorSnackbar('Latitude must be between -90 and 90');
  //               return;
  //             }
  //
  //             if (lng < -180 || lng > 180) {
  //               controller.showErrorSnackbar('Longitude must be between -180 and 180');
  //               return;
  //             }
  //
  //             controller.updateVehicleLocation(
  //                 vehicle.vehicleId,
  //                 Location(latitude: lat, longitude: lng)
  //             );
  //             Get.back();
  //           },
  //           child: const Text('Update Location'),
  //         ),
  //       ],
  //     ),
  //   );
  // }
}