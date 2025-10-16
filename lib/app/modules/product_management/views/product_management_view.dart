import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/app_bar_section.dart';
import 'package:warehouse_panel/app/modules/app_drawer.dart';
import '../controllers/product_management_controller.dart';

class ProductManagementView extends GetView<ProductManagementController> {
  const ProductManagementView({super.key});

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
                          'Warehouse Product Management',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => controller.showAddEditProductDialog(),
                          icon: const Icon(Icons.add),
                          label: const Text('Add New Product'),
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
                        onChanged: (value) =>
                        controller.searchQuery.value = value,
                        decoration: InputDecoration(
                          labelText: 'Search Products',
                          hintText: 'Search by name or category',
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
                      } else if (controller.errorMessage.isNotEmpty) {
                        return Center(
                            child: Text(
                              'Error: ${controller.errorMessage.value}',
                              style: const TextStyle(color: Colors.red),
                            ));
                      } else if (controller.products.isEmpty) {
                        return const Center(child: Text('No products found.'));
                      } else {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: 1300, // Adjusted width for removed SKU column
                            child: DataTable(
                              columnSpacing: 5,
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
                                    label: Text('Name',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Category',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Price',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Dist. Price',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Retail Price',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Wholesale Price',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Stock',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Min Qty',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Actions',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                              ],
                              rows: controller.filteredProducts.map((product) {
                                return DataRow(
                                  cells: [
                                    DataCell(Text(product.name)),
                                    DataCell(Text(product.category)),
                                    DataCell(Text('\$${product.price.toStringAsFixed(2)}')),
                                    DataCell(Text('\$${product.distributorPrice.toStringAsFixed(2)}')),
                                    DataCell(Text('\$${product.retailerPrice.toStringAsFixed(2)}')),
                                    DataCell(Text('\$${product.wholesalerPrice.toStringAsFixed(2)}')),
                                    DataCell(Text(product.stock.toString())),
                                    DataCell(Text(product.minimumOrderQuantity.toString())),
                                    DataCell(Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.blue),
                                          onPressed: () => controller
                                              .showAddEditProductDialog(product: product),
                                          tooltip: 'Edit Product',
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red),
                                          onPressed: () => controller
                                              .showDeleteConfirmationDialog(product),
                                          tooltip: 'Delete Product',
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
}