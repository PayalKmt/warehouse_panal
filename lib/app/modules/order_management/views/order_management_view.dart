import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:warehouse_panel/app/modules/app_bar_section.dart';
import 'package:warehouse_panel/app/modules/app_drawer.dart';
import '../controllers/order_management_controller.dart';

class OrderManagementView extends GetView<OrderManagementController> {
  const OrderManagementView({super.key});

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
                      children: [
                        const Text(
                          'Warehouse Orders Management',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(width: 20),
                        // Obx(() => DropdownButton<String>(
                        //   value: controller.selectedWarehouseId.value.isEmpty
                        //       ? null
                        //       : controller.selectedWarehouseId.value,
                        //   hint: const Text('Select Warehouse'),
                        //   items: const [
                        //     DropdownMenuItem(value: 'WH001', child: Text('Warehouse 1')),
                        //     DropdownMenuItem(value: 'WH002', child: Text('Warehouse 2')),
                        //   ],
                        //   onChanged: (value) {
                        //     controller.selectedWarehouseId.value = value!;
                        //     controller.loadOrders();
                        //   },
                        // )),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _buildSearchAndFilterRow(),
                    const SizedBox(height: 16),
                    _buildOrdersTable(),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchAndFilterRow() {
    return Row(
      children: [
        Expanded(
          child: TextField(
            onChanged: (value) => controller.searchQuery.value = value,
            decoration: InputDecoration(
              labelText: 'Search Orders',
              hintText: 'Search by Order ID, Store, Phone, or Address',
              prefixIcon: const Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              contentPadding: const EdgeInsets.symmetric(
                  vertical: 12, horizontal: 16),
            ),
          ),
        ),
        const SizedBox(width: 16),
        ElevatedButton.icon(
          onPressed: controller.loadOrders,
          icon: const Icon(Icons.refresh),
          label: const Text('Refresh'),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
      ],
    );
  }

  Widget _buildOrdersTable() {
    return Obx(() {
      if (controller.isLoading.value) {
        return const Center(child: CircularProgressIndicator());
      }

      if (controller.errorMessage.isNotEmpty) {
        return Center(
          child: Text(
            'Error: ${controller.errorMessage.value}',
            style: const TextStyle(color: Colors.red),
          ),
        );
      }

      if (controller.orders.isEmpty) {
        return Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('No orders found for selected warehouse'),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: controller.loadOrders,
                child: const Text('Retry'),
              ),
            ],
          ),
        );
      }

      return SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SizedBox(
          width: 1800, // Adjusted width for all columns
          child: DataTable(
            columnSpacing: 16,
            dataRowMaxHeight: 60,
            dataRowMinHeight: 50,
            headingRowColor: WidgetStateProperty.all(Colors.grey[100]),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            columns: const [
              DataColumn(label: Text('Order ID', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Store', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Owner', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Phone', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Address', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Est. Delivery', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Payment', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Status', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Agent', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Products', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Total', style: TextStyle(fontWeight: FontWeight.bold))),
              DataColumn(label: Text('Actions', style: TextStyle(fontWeight: FontWeight.bold))),
            ],
            rows: controller.filteredOrders.map((order) {
              final storeInfo = order.storeInfo;
              final deliveryTime = DateTime.fromMillisecondsSinceEpoch(
                order.estimatedDeliveryTime['_seconds'] * 1000,
              );

              return DataRow(
                cells: [
                  DataCell(Text(order.orderId)),
                  DataCell(
                    Tooltip(
                      message: storeInfo?['storeName'] ?? 'N/A',
                      child: Text(
                        storeInfo?['storeName'] ?? 'N/A',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ),
                  DataCell(Text(storeInfo?['ownerName'] ?? 'N/A')),
                  DataCell(Text(storeInfo?['phoneNumber'] ?? 'N/A')),
                  DataCell(
                    Tooltip(
                      message: storeInfo?['address'] ?? 'No address',
                      child: Text(
                        storeInfo?['address'] ?? 'N/A',
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ),
                  ),
                  DataCell(Text(DateFormat('MMM dd, yyyy HH:mm').format(deliveryTime))),
                  DataCell(Text(order.paymentMethod.replaceAll('_', ' ').capitalizeFirst!)),
                  DataCell(
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _getOrderStatusColor(order.status),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        order.status.capitalizeFirst ?? '',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                      ),
                    ),
                  ),
                  DataCell(Text(order.deliveryAgentId ?? 'Unassigned')),
                  DataCell(
                    Tooltip(
                      message: order.products
                          .map((p) => '${p['name']} (x${p['quantity']})')
                          .join('\n'),
                      child: Text(
                        '${order.products.length} items',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),
                  DataCell(Text('\$${order.totalAmount.toStringAsFixed(2)}')),
                  DataCell(
                    Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, size: 20),
                          onPressed: () => controller.showStatusUpdateDialog(order),
                          tooltip: 'Update Status',
                          color: Colors.blue,
                        ),
                        const SizedBox(width: 8),
                        if (order.deliveryAgentId == null)
                          IconButton(
                            icon: const Icon(Icons.person_add, size: 20),
                            onPressed: () => controller.showAssignOrderDialog(order),
                            tooltip: 'Assign Agent',
                            color: Colors.green,
                          )
                        else
                          IconButton(
                            icon: const Icon(Icons.person_remove, size: 20),
                            onPressed: () => controller.assignToDeliveryAgent(
                              orderId: order.orderId,
                              deliveryAgentId: '', // Will trigger unassignment
                            ),
                            tooltip: 'Unassign Agent',
                            color: Colors.red,
                          ),
                      ],
                    ),
                  ),
                ],
              );
            }).toList(),
          ),
        ),
      );
    });
  }

  Color _getOrderStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'confirmed':
        return Colors.blue;
      case 'shipped':
        return Colors.green;
      case 'delivered':
        return Colors.purple;
      case 'canceled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}