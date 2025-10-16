import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:warehouse_panel/app/modules/home/controllers/home_controller.dart';

import 'build_chart_card.dart';
import 'build_placeholder_chart.dart';

class BuildChartsSection extends GetView<HomeController> {
  const BuildChartsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 3,
          child: BuildChartCard(
            title: 'Average Store Time',
            child: BuildPlaceholderChart(
              label: 'Bar Chart Placeholder',
              data: controller.averageStoreTimeData,
            ),
          ),
        ),
        const SizedBox(width: 24),
        Expanded(
          flex: 2,
          child: BuildChartCard(
            title: "Today's Delivery Routes",
            child: Container(
              height: 200, // Fixed height for the map placeholder
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.map, size: 48, color: Colors.grey[500]),
                    const SizedBox(height: 8),
                    Text(
                      'Map Component - Delivery Routes',
                      style: GoogleFonts.inter(color: Colors.grey[600]),
                    ),
                    const SizedBox(height: 16),
                    // Route buttons
                    Wrap(
                      spacing: 8.0,
                      runSpacing: 8.0,
                      children: [
                        buildRouteButton('Van 1: South Route'),
                        buildRouteButton('Van 2: East Route'),
                        buildRouteButton('Van 3: West Route'),
                        buildRouteButton('Van 4: North Route'),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

Widget buildRouteButton(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    decoration: BoxDecoration(
      color: const Color(0xFFE0F7FA), // Light blue
      borderRadius: BorderRadius.circular(8),
      border: Border.all(color: const Color(0xFF00BCD4)), // Teal border
    ),
    child: Text(
      text,
      style: GoogleFonts.inter(
        fontSize: 12,
        color: const Color(0xFF00BCD4), // Teal text
        fontWeight: FontWeight.w500,
      ),
    ),
  );
}
