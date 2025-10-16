import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:warehouse_panel/app/modules/app_bar_section.dart';
import 'package:warehouse_panel/app/modules/app_drawer.dart';
import '../controllers/promotional_management_controller.dart';

class PromotionalManagementView extends GetView<PromotionalManagementController> {
  const PromotionalManagementView({super.key});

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
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Promo Code Management',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => controller.showAddEditPromoDialog(context),
                          icon: const Icon(Icons.add),
                          label: const Text('Add New Promo Code'),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: TextField(
                        // onChanged: (value) => controller.searchQuery.value = value,
                        decoration: InputDecoration(
                          labelText: 'Search Promo Codes',
                          hintText: 'Search by code, discount or status',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                        ),
                      ),
                    ),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (controller.promoCodes.isEmpty) {
                        return const Center(child: Text('No promo codes found.'));
                      } else {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: 1200, // Adjusted width for columns
                            child: DataTable(
                              columnSpacing: 24,
                              dataRowMaxHeight: 60,
                              dataRowMinHeight: 50,
                              headingRowColor:
                              WidgetStateProperty.all(Colors.grey[100]),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              columns: const [
                                DataColumn(
                                    label: Text('Code',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Discount',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Valid Period',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Usage',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Status',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Actions',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                              ],
                              rows: controller.promoCodes.map((promo) {
                                final status = controller.getStatus(promo);
                                final usage = controller.getUsageText(promo);
                                final validPeriod =
                                    '${DateFormat('MMM d, y').format(promo.startDate)} - '
                                    '${DateFormat('MMM d, y').format(promo.endDate)}';

                                return DataRow(
                                  cells: [
                                    DataCell(
                                      Text(promo.code,
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold)),
                                    ),
                                    DataCell(Text('${promo.discountPercentage}%')),
                                    DataCell(Text(validPeriod)),
                                    DataCell(Text(usage)),
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: _getStatusColor(status),
                                          borderRadius: BorderRadius.circular(12),
                                        ),
                                        child: Text(
                                          status,
                                          style: const TextStyle(
                                              color: Colors.white),
                                        ),
                                      ),
                                    ),
                                    DataCell(Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.blue),
                                          onPressed: () => controller.showAddEditPromoDialog(
                                              context, promoCode: promo),
                                          tooltip: 'Edit Promo Code',
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red),
                                          onPressed: () => controller.showDeleteConfirmationDialog(
                                              context, promo.promoCodeId),
                                          tooltip: 'Delete Promo Code',
                                        ),
                                      ],
                                    )),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      }
                    }),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Active':
        return Colors.green;
      case 'Pending':
        return Colors.blue;
      case 'Expired':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}