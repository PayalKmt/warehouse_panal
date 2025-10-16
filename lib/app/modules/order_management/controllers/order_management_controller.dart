import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/order_management/models/order_model.dart';
import 'package:warehouse_panel/app/services/apiServices/order_api_service.dart';

class OrderManagementController extends GetxController {
  final OrderApiService orderApiService;
  OrderManagementController({required this.orderApiService});

  final RxList<Order> orders = <Order>[].obs;
  final RxBool isLoading = true.obs;
  final RxString errorMessage = ''.obs;
  final RxString searchQuery = ''.obs;
  // final RxString selectedWarehouseId = ''.obs;
  final String warehouseId = 'a2c6de5f-e669-4c9d-a529-e7f749ac0d1d';

  final List<String> availablePaymentMethods = [
    "credit_card",
    "debit_card",
    "paypal",
    "bank_transfer",
    "cash_on_delivery",
  ];

  final List<String> availableOrderStatuses = [
    'pending',
    'confirmed',
    'shipped',
    'delivered',
    'canceled',
  ];

  List<Order> get filteredOrders {
    if (searchQuery.isEmpty) return orders;

    final query = searchQuery.toLowerCase();
    return orders.where((order) {
      return order.orderId.toLowerCase().contains(query) ||
          (order.storeInfo?['storeName']?.toLowerCase().contains(query) ??
              false) ||
          (order.storeInfo?['ownerName']?.toLowerCase().contains(query) ??
              false) ||
          (order.storeInfo?['phoneNumber']?.toLowerCase().contains(query) ??
              false) ||
          (order.storeInfo?['address']?.toLowerCase().contains(query) ??
              false) ||
          order.status.toLowerCase().contains(query) ||
          (order.deliveryAgentId?.toLowerCase().contains(query) ?? false);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    loadOrders();
    ever(searchQuery, (_) => orders.refresh());
  }

  Future<void> loadOrders() async {
    try {
      isLoading(true);
      errorMessage('');

      if (warehouseId.isEmpty) {
        throw Exception('No warehouse selected');
      }

      final fetchedOrders = await orderApiService.getOrdersByWarehouse(
        warehouseId,
      );
      orders.assignAll(fetchedOrders);
    } catch (e) {
      errorMessage('Failed to load orders: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Failed to load orders',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> createOrder(Order order) async {
    try {
      isLoading(true);
      final createdOrder = await orderApiService.createOrder(order);
      orders.add(createdOrder);
      Get.snackbar(
        'Success',
        'Order created successfully',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      errorMessage('Failed to create order: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Failed to create order',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateOrderStatus(String orderId, String status) async {
    try {
      isLoading(true);
      final updatedOrder = await orderApiService.updateOrderStatus(
        orderId,
        status,
      );

      final index = orders.indexWhere((o) => o.orderId == orderId);
      if (index != -1) {
        orders[index] = updatedOrder;
      }

      Get.snackbar(
        'Success',
        'Order status updated to $status',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      errorMessage('Failed to update order status: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Failed to update order status',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> assignToDeliveryAgent({
    required String orderId,
    required String deliveryAgentId,
  }) async {
    try {
      isLoading(true);
      final updatedOrder = await orderApiService.assignToDeliveryAgent(
        orderId: orderId,
        deliveryAgentId: deliveryAgentId,
      );

      final index = orders.indexWhere((o) => o.orderId == orderId);
      if (index != -1) {
        orders[index] = updatedOrder;
      }

      Get.snackbar(
        'Success',
        deliveryAgentId.isEmpty
            ? 'Agent unassigned successfully'
            : 'Order shipped and assigned to agent',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } catch (e) {
      errorMessage('Failed to assign order: ${e.toString()}');
      Get.snackbar(
        'Error',
        'Failed to assign order',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading(false);
    }
  }

  void showAssignOrderDialog(Order order) {
    final TextEditingController agentIdController = TextEditingController();

    Get.dialog(
      AlertDialog(
        title: Text('Assign Order ${order.orderId}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Enter the ID of the delivery agent'),
            const SizedBox(height: 16),
            TextField(
              controller: agentIdController,
              decoration: const InputDecoration(
                labelText: 'Delivery Agent ID',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (agentIdController.text.isEmpty) {
                Get.snackbar(
                  'Error',
                  'Agent ID cannot be empty',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                );
                return;
              }

              assignToDeliveryAgent(
                orderId: order.orderId,
                deliveryAgentId: agentIdController.text,
              );
              Get.back();
            },
            child: const Text('Assign'),
          ),
        ],
      ),
    );
  }

  void showStatusUpdateDialog(Order order) {
    String? selectedStatus = order.status;

    Get.dialog(
      AlertDialog(
        title: Text('Update Order ${order.orderId} Status'),
        content: DropdownButtonFormField<String>(
          value: selectedStatus,
          items:
              availableOrderStatuses.map((status) {
                return DropdownMenuItem(
                  value: status,
                  child: Text(status.capitalizeFirst!),
                );
              }).toList(),
          onChanged: (value) => selectedStatus = value,
          decoration: const InputDecoration(
            labelText: 'Select Status',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(onPressed: Get.back, child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (selectedStatus != null && selectedStatus != order.status) {
                updateOrderStatus(order.orderId, selectedStatus!);
                Get.back();
              }
            },
            child: const Text('Update'),
          ),
        ],
      ),
    );
  }
}
