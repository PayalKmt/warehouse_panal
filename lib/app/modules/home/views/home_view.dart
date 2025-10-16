import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:warehouse_panel/app/modules/app_bar_section.dart';
import 'package:warehouse_panel/app/modules/app_drawer.dart';

import '../controllers/home_controller.dart';
import 'build_bottom_charts_and_status.dart';
import 'build_charts_section.dart';
import 'build_overview_cards.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: AppDrawer(),
      appBar: AppBarSection(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Overview',
              style: GoogleFonts.inter(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF2C3E50), // Darker text
              ),
            ),
            Text(
              'last month',
              style: GoogleFonts.inter(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 24),
            BuildOverviewCards(),
            const SizedBox(height: 32),
            BuildChartsSection(),
            const SizedBox(height: 32),
            BuildBottomChartsAndStatus(),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}
