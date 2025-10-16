import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

import '../controllers/home_controller.dart';
import 'build_chart_card.dart';
import 'build_placeholder_chart.dart';

class BuildBottomChartsAndStatus extends GetView<HomeController> {
  const BuildBottomChartsAndStatus({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 1,
          child: BuildChartCard(
            title: 'Category Distribution',
            child: BuildPlaceholderChart(
              isDonut: true,
              label: 'Donut Chart Placeholder',
              data: controller.categoryDistributionData,
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 1,
          child: BuildChartCard(
            title: 'Monthly Orders',
            child: BuildPlaceholderChart(
              label: 'Bar Chart Placeholder',
              data: controller.monthlyOrdersData,
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 1,
          child: BuildChartCard(
            title: 'Monthly Sales Trend',
            child: BuildPlaceholderChart(
              isLine: true,
              label: 'Line Chart Placeholder',
              data: controller.monthlySalesTrendData,
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 1,
          child: BuildChartCard(
            title: 'Delivery Agents Status',
            actionText: 'View All',
            onActionTap:
                () => Get.snackbar('Action', 'View All Delivery Agents'),
            child: Obx(
              () => Column(
                children:
                    controller.deliveryAgentsStatus.map((agent) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(vertical: 8.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  agent['name'],
                                  style: GoogleFonts.inter(
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  agent['time'],
                                  style: GoogleFonts.inter(
                                    fontSize: 12,
                                    color: Colors.grey[600],
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              width: 10,
                              height: 10,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color:
                                    agent['status'] == 'Active'
                                        ? Colors.green
                                        : Colors.red,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
