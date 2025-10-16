import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/warehouse_profile_management/controllers/warehouse_profile_management_controller.dart';

import '../warehouse_model.dart';

class SubscriptionPlansScreen
    extends GetView<WarehouseProfileManagementController> {
  const SubscriptionPlansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Available Plans')),
      body: Obx(() {
        if (controller.isLoading.value && controller.availablePlans.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: controller.availablePlans.length,
          itemBuilder: (context, index) {
            final plan = controller.availablePlans[index];
            final isCurrentPlan =
                controller.warehouse.value?.subscriptionPlan.planName ==
                plan.planName;

            return _buildPlanCard(plan, isCurrentPlan);
          },
        );
      }),
    );
  }

  Widget _buildPlanCard(SubscriptionPlan plan, bool isCurrentPlan) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  plan.planName.toUpperCase(),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Theme.of(Get.context!).primaryColor,
                  ),
                ),
                if (isCurrentPlan)
                  Chip(
                    label: const Text('CURRENT PLAN'),
                    backgroundColor: Colors.green[100],
                  ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '\$${plan.price.toStringAsFixed(2)} per ${plan.billingCycle}',
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 16),
            const Text(
              'Features:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            ...plan.features.map(
              (feature) => Padding(
                padding: const EdgeInsets.only(left: 8.0, top: 4.0),
                child: Text('• $feature'),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Limitations:',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 4.0),
              child: Text('• Max Users: ${plan.maxUsers}'),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 8.0, top: 4.0),
              child: Text(
                '• Max Orders: ${plan.maxOrders == 999999 ? 'Unlimited' : plan.maxOrders}',
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed:
                    isCurrentPlan
                        ? null
                        : () => _showConfirmationDialog(plan.planName),
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: Text(
                  isCurrentPlan ? 'CURRENT PLAN' : 'SELECT THIS PLAN',
                  style: const TextStyle(fontSize: 16),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showConfirmationDialog(String planName) {
    Get.defaultDialog(
      title: 'Confirm Plan Change',
      middleText: 'Are you sure you want to change to the $planName plan?',
      textConfirm: 'Confirm',
      textCancel: 'Cancel',
      confirmTextColor: Colors.white,
      onConfirm: () async {
        Get.back();
        await controller.changeSubscriptionPlan(planName);
        Get.back(); // Close the plans screen after change
      },
    );
  }
}
