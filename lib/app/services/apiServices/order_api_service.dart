import 'dart:convert';
import 'package:http/http.dart' as http;

import '../../modules/order_management/models/order_model.dart';
import '../config/api_config.dart';

class OrderApiService {
  final http.Client client;

  OrderApiService({required this.client});

  Future<List<Order>> getOrdersByWarehouse(String warehouseId) async {
    final response = await client.get(
      Uri.parse('${ApiConfig.getOrdersByWarehouse}/$warehouseId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Order.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load orders for warehouse $warehouseId');
    }
  }

  Future<List<Order>> getOrdersByStore(String storeId) async {
    final response = await client.get(
      Uri.parse('${ApiConfig.getOrdersByStore}/$storeId'),
      headers: {'Content-Type': 'application/json'},
    );

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Order.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load orders for store $storeId');
    }
  }

  Future<Order> createOrder(Order order) async {
    final response = await client.post(
      Uri.parse(ApiConfig.createOrder),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(order.toJson()),
    );

    if (response.statusCode == 201) {
      return Order.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to create order');
    }
  }

  Future<Order> updateOrderStatus(String orderId, String status) async {
    String url = '${ApiConfig.updateOrderStatus}/$orderId';
    final response = await client.put(
      Uri.parse(url),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'status': status,
      }),
    );

    print(Order.fromJson(json.decode(response.body)['order']));
    if (response.statusCode == 200) {
      return Order.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update order status');
    }
  }

  Future<Order> assignToDeliveryAgent({
    required String orderId,
    required String deliveryAgentId,
  }) async {
    final response = await client.put(
      Uri.parse('${ApiConfig.assignToDeliveryAgent}/$orderId'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode({
        'deliveryAgentId': deliveryAgentId,
      }),
    );

    print(response.body);
    if (response.statusCode == 200) {
      return Order.fromJson(json.decode(response.body)['order']);
    } else {
      throw Exception('Failed to assign delivery agent');
    }
  }
}