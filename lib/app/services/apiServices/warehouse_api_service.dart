import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:warehouse_panel/app/modules/warehouse_profile_management/warehouse_model.dart';
import 'package:warehouse_panel/app/services/config/api_config.dart';

class WarehouseRepository extends GetxService {

  Future<Warehouse> getWarehouseProfile(String warehouseId) async {
    try {
      String url = '${ApiConfig.getWarehouseProfile}/$warehouseId';
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      print(response.body);
      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        final data = decoded['data'];
        return Warehouse.fromJson(data);
      } else {
        throw Exception('Failed to load warehouse profile');
      }
    } catch (e) {
      throw Exception('Error fetching warehouse profile: $e');
    }
  }

  Future<List<SubscriptionPlan>> getAvailablePlans() async {
    try {
      String url = ApiConfig.getAvailablePlans;
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> decoded = json.decode(response.body);
        final Map<String, dynamic> plansJson = decoded['data'];

        return plansJson.entries.map((entry) {
          final planData = entry.value;
          final limitations = planData['limitations'];

          return SubscriptionPlan(
            planName: planData['name'],
            price: planData['price'].toDouble(),
            billingCycle: 'monthly', // You can update this from backend if needed
            startDate: DateTime.now(),
            maxUsers: limitations['maxUsers'] == 'unlimited' ? 999999 : limitations['maxUsers'],
            maxOrders: limitations['maxOrders'] == 'unlimited' ? 999999 : limitations['maxOrders'],
            features: List<String>.from(planData['features']),
            status: 'active',
            autoRenew: true,
          );
        }).toList();
      } else {
        throw Exception('Failed to load available plans');
      }
    } catch (e) {
      throw Exception('Error fetching available plans: $e');
    }
  }


  Future<void> updateSubscriptionPlan({
    required String warehouseId,
    required String newPlan,
    bool immediate = false,
    bool prorated = true,
    String? promocode,
  }) async {
    try {
      String url = '${ApiConfig.updateSubscriptionPlan}/$warehouseId';
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'newPlan': newPlan,
          'immediate': immediate,
          'prorated': prorated,
          'promocode': promocode,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to update subscription plan');
      }
    } catch (e) {
      throw Exception('Error updating subscription plan: $e');
    }
  }
}