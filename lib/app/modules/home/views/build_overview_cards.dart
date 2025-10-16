import 'package:flutter/material.dart';
import 'package:warehouse_panel/app/modules/home/controllers/home_controller.dart';
import 'package:get/get.dart';

import 'build_info_card.dart';

class BuildOverviewCards extends GetView<HomeController> {
  const BuildOverviewCards({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(
          () => GridView.count(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisCount: 4,
            childAspectRatio: 2.5,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12, // Adjust width/height ratio of cards
        children: [
          BuildInfoCard(
            icon: Icons.person_outline,
            title: 'Active Delivery Agents',
            value: controller.activeDeliveryAgents.value,
            iconColor: Colors.blueAccent,
            valueColor: Colors.blueAccent,
          ),
          BuildInfoCard(
            icon: Icons.delivery_dining,
            title: 'Active Vans',
            value: controller.activeVans.value,
            iconColor: Colors.redAccent,
            valueColor: Colors.redAccent,
          ),
          BuildInfoCard(
            icon: Icons.storefront,
            title: 'Stores Visited Today',
            value: controller.storesVisitedToday.value.toString(),
            iconColor: Colors.deepPurpleAccent,
            valueColor: Colors.deepPurpleAccent,
          ),
          BuildInfoCard(
            icon: Icons.attach_money,
            title: 'Total Revenue Today',
            value: '₹ ${controller.totalRevenueToday.value}',
            iconColor: Colors.green,
            valueColor: Colors.green,
          ),
          BuildInfoCard(
            icon: Icons.attach_money,
            title: 'Total Revenue (Month)',
            value: '₹ ${controller.totalRevenueMonth.value}',
            iconColor: Colors.blueAccent,
            valueColor: Colors.blueAccent,
          ),
          BuildInfoCard(
            icon: Icons.warning_amber,
            title: 'Low Stock Items',
            value: controller.lowStockItems.value.toString(),
            iconColor: Colors.orange,
            valueColor: Colors.orange,
          ),
          BuildInfoCard(
            icon: Icons.store,
            title: 'Total Stores',
            value: controller.totalStores.value.toString(),
            iconColor: Colors.deepPurpleAccent,
            valueColor: Colors.deepPurpleAccent,
          ),
          BuildInfoCard(
            icon: Icons.inventory,
            title: 'Total Inventory',
            value: controller.totalInventory.value,
            iconColor: Colors.orangeAccent,
            valueColor: Colors.orangeAccent,
          ),
        ],
      ),
    );
  }
}
