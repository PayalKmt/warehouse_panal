import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/warehouse_profile_management/views/subscription_plan_screen.dart';

import '../controllers/warehouse_profile_management_controller.dart';
import '../warehouse_model.dart';

class WarehouseProfileManagementView
    extends GetView<WarehouseProfileManagementController> {
  const WarehouseProfileManagementView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Warehouse Profile'),
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: controller.fetchWarehouseProfile,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.warehouse.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        final warehouse = controller.warehouse.value;
        if (warehouse == null) {
          return const Center(child: Text('No warehouse data available'));
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(warehouse),
              const SizedBox(height: 24),
              _buildWarehouseDetails(warehouse),
              const SizedBox(height: 24),
              _buildSubscriptionCard(warehouse),
              const SizedBox(height: 24),
              _buildUsersList(warehouse.users),
            ],
          ),
        );
      }),
    );
  }
}

Widget _buildProfileHeader(Warehouse warehouse) {
  return Row(
    children: [
      CircleAvatar(
        radius: 40,
        backgroundColor: Colors.grey[200],
        backgroundImage:
            warehouse.logoUrl.isNotEmpty
                ? NetworkImage(warehouse.logoUrl)
                : null,
        child:
            warehouse.logoUrl.isEmpty
                ? const Icon(Icons.warehouse, size: 40)
                : null,
      ),
      const SizedBox(width: 16),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            warehouse.warehouseName,
            style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          // Text(
          //   warehouse.warehouseCode,
          //   style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          // ),
          Text(
            '${warehouse.city}, ${warehouse.state}',
            style: TextStyle(fontSize: 16, color: Colors.grey[600]),
          ),
        ],
      ),
    ],
  );
}

Widget _buildWarehouseDetails(Warehouse warehouse) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Warehouse Details',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          _buildDetailRow('Address', warehouse.address),
          _buildDetailRow('Capacity', '${warehouse.capacity} SQFT'),
          _buildDetailRow('Type', warehouse.warehouseType),
          _buildDetailRow('Operational Hours', warehouse.operationalHours),
          _buildDetailRow('Contact', warehouse.contactNumberDisplay),
          if (warehouse.gstNumber.isNotEmpty)
            _buildDetailRow('GST Number', warehouse.gstNumber),
          if (warehouse.panNumber.isNotEmpty)
            _buildDetailRow('PAN Number', warehouse.panNumber),
        ],
      ),
    ),
  );
}

Widget _buildDetailRow(String label, String value) {
  return Padding(
    padding: const EdgeInsets.symmetric(vertical: 8.0),
    child: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          width: 120,
          child: Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(child: Text(value)),
      ],
    ),
  );
}

Widget _buildSubscriptionCard(Warehouse warehouse) {
  final subscription = warehouse.subscriptionPlan;
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Subscription Plan',
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextButton(
                onPressed: () => Get.to(() => SubscriptionPlansScreen()),
                child: const Text('Change Plan'),
              ),
            ],
          ),
          const Divider(),
          _buildDetailRow('Current Plan', subscription.planName.toUpperCase()),
          _buildDetailRow('Status', subscription.status.toUpperCase()),
          _buildDetailRow(
            'Price',
            '\$${subscription.price.toStringAsFixed(2)}',
          ),
          _buildDetailRow('Billing Cycle', subscription.billingCycle),
          _buildDetailRow(
            'Started On',
            '${subscription.startDate.day}/${subscription.startDate.month}/${subscription.startDate.year}',
          ),
          if (subscription.endDate != null)
            _buildDetailRow(
              'Renews On',
              '${subscription.endDate!.day}/${subscription.endDate!.month}/${subscription.endDate!.year}',
            ),
          _buildDetailRow('Max Users', subscription.maxUsers.toString()),
          _buildDetailRow(
            'Max Orders',
            subscription.maxOrders == 999999
                ? 'Unlimited'
                : subscription.maxOrders.toString(),
          ),
          const SizedBox(height: 8),
          const Text(
            'Features:',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          ...subscription.features
              .map(
                (feature) => Padding(
                  padding: const EdgeInsets.only(left: 8.0, top: 4.0),
                  child: Text('• $feature'),
                ),
              )
              .toList(),
        ],
      ),
    ),
  );
}

Widget _buildUsersList(List<WarehouseUser> users) {
  return Card(
    child: Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Assigned Users',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          ...users
              .map(
                (user) => ListTile(
                  leading: CircleAvatar(child: Text(user.userName[0])),
                  title: Text(user.userName),
                  subtitle: Text('${user.role} • ${user.userType}'),
                  trailing: Text(user.phoneNumber),
                ),
              )
              .toList(),
        ],
      ),
    ),
  );
}
