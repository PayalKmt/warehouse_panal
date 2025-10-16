import 'dart:convert';
import 'package:http/http.dart' as http;

import '../config/api_config.dart';
import 'package:warehouse_panel/app/modules/vehicle_management/vehicle_model.dart';

class VehicleApiService {
  // Get all vehicles
  Future<List<Vehicle>> getVehicles(String warehouseId) async {
    try {
      String url = '${ApiConfig.getVehicles}/$warehouseId';
      final response = await http.get(Uri.parse(url));

      print(response.body);

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);

        // Handle response format
        if (decoded is Map && decoded.containsKey('vehicles')) {
          final vehiclesData = decoded['vehicles'] as List;
          return vehiclesData.map<Vehicle>((v) => Vehicle.fromJson(v)).toList();
        } else if (decoded is List) {
          return decoded.map<Vehicle>((v) => Vehicle.fromJson(v)).toList();
        }
        throw Exception('Unexpected response format');
      }
      throw Exception('Failed to load vehicles: ${response.statusCode}');
    } catch (e) {
      print('Error in getVehicles: $e');
      rethrow;
    }
  }

  // Add a new vehicle
  Future<Vehicle> addVehicle(Map<String, dynamic> vehicleData) async {
    try {
      // Remove null values from the request
      final cleanData = vehicleData..removeWhere((key, value) => value == null);

      final response = await http.post(
        Uri.parse(ApiConfig.createVehicle),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(cleanData),
      );

      print(response.body);
      if (response.statusCode == 201 || response.statusCode == 200) {
        return Vehicle.fromJson(json.decode(response.body));
      }
      throw Exception('Failed to add vehicle: ${response.statusCode}');
    } catch (e) {
      print('Error in addVehicle: $e');
      rethrow;
    }
  }

  // Update vehicle details
  Future<Vehicle> updateVehicle(
    String vehicleId,
    Map<String, dynamic> vehicleData,
  ) async {
    try {
      // Remove null values from the request
      final cleanData = vehicleData..removeWhere((key, value) => value == null);
      print(vehicleId);
      String url = '${ApiConfig.updateVehicle}/$vehicleId';
      final response = await http.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(cleanData),
      );
      print(response.body);

      if (response.statusCode == 200) {
        return Vehicle.fromJson(json.decode(response.body));
      }
      throw Exception('Failed to update vehicle: ${response.statusCode}');
    } catch (e) {
      print('Error in updateVehicle: $e');
      rethrow;
    }
  }

  // Delete a vehicle
  Future<void> deleteVehicle(String vehicleId) async {
    try {
      print(vehicleId);
      String url = '${ApiConfig.deleteVehicle}/$vehicleId';
      final response = await http.delete(Uri.parse(url));
      print(response.body);

      if (response.statusCode != 200) {
        throw Exception('Failed to delete vehicle: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in deleteVehicle: $e');
      rethrow;
    }
  }

  // Assign vehicle to agent
  Future<void> assignVehicleToAgent(String vehicleId, String agentId) async {
    try {
      String url = '${ApiConfig.assignToAgent}/$vehicleId';
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'agentId': agentId}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to assign vehicle: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in assignVehicleToAgent: $e');
      rethrow;
    }
  }

  // Unassign vehicle from agent
  Future<void> unassignVehicle(String vehicleId) async {
    try {
      final response = await http.post(
        Uri.parse('${ApiConfig.assignToAgent}/unassign'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'vehicleId': vehicleId}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to unassign vehicle: ${response.statusCode}');
      }
    } catch (e) {
      print('Error in unassignVehicle: $e');
      rethrow;
    }
  }
}
