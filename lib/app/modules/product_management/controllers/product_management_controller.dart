import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/apiServices/product_api_service.dart';
import '../product_model.dart';

class ProductManagementController extends GetxController {
  final ProductApiService productApiService;
  final String warehouseId = 'a2c6de5f-e669-4c9d-a529-e7f749ac0d1d';

  ProductManagementController({required this.productApiService});

  var products = <Product>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var searchQuery = ''.obs;

  final List<String> availableCategories = [
    'Electronics',
    'Apparel',
    'Home Goods',
    'Food & Beverage',
    'Books',
    'Other'
  ];

  List<Product> get filteredProducts {
    if (searchQuery.isEmpty) return products;
    return products.where((product) {
      final query = searchQuery.toLowerCase();
      return product.name.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
    ever(searchQuery, (_) => products.refresh());
  }

  Future<void> fetchProducts() async {
    try {
      isLoading(true);
      errorMessage('');
      final fetchedProducts = await productApiService.getProducts(warehouseId);
      products.assignAll(fetchedProducts);
    } catch (e) {
      errorMessage('Failed to load products: ${e.toString()}');
      showErrorSnackbar('Failed to load products', e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> addProduct(Product product) async {
    try {
      isLoading(true);
      final newProduct = await productApiService.addProduct(product);
      products.add(newProduct);
      showSuccessSnackbar('Product ${product.name} added successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to add product', e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateProduct(Product updatedProduct) async {
    try {
      isLoading(true);
      final product = await productApiService.updateProduct(updatedProduct);
      final index = products.indexWhere((p) => p.productId == updatedProduct.productId);
      if (index != -1) products[index] = product;
      showSuccessSnackbar('Product ${updatedProduct.name} updated successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to update product', e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      isLoading(true);
      await productApiService.deleteProduct(productId);
      products.removeWhere((product) => product.productId == productId);
      showSuccessSnackbar('Product deleted successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to delete product', e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> assignPromoCode(String productId, String promoCodeId) async {
    try {
      isLoading(true);
      await productApiService.assignPromoCode(productId, promoCodeId);
      showSuccessSnackbar('Promo code assigned successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to assign promo code', e.toString());
    } finally {
      isLoading(false);
    }
  }

  Future<void> unassignPromoCode(String productId, String promoCodeId) async {
    try {
      isLoading(true);
      await productApiService.unassignPromoCode(productId, promoCodeId);
      showSuccessSnackbar('Promo code unassigned successfully!');
    } catch (e) {
      showErrorSnackbar('Failed to unassign promo code', e.toString());
    } finally {
      isLoading(false);
    }
  }

  void showAddEditProductDialog({Product? product}) {
    final nameController = TextEditingController(text: product?.name ?? '');
    final priceController = TextEditingController(text: product?.price.toString() ?? '');
    final distributorPriceController = TextEditingController(text: product?.distributorPrice.toString() ?? '');
    final retailerPriceController = TextEditingController(text: product?.retailerPrice.toString() ?? '');
    final wholesalerPriceController = TextEditingController(text: product?.wholesalerPrice.toString() ?? '');
    final stockController = TextEditingController(text: product?.stock.toString() ?? '');
    final minOrderQuantityController = TextEditingController(text: product?.minimumOrderQuantity.toString() ?? '');
    final supplierIdController = TextEditingController(text: product?.supplierId ?? '');
    final RxString selectedCategory = (product?.category ?? availableCategories.first).obs;

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(product == null ? 'Add New Product' : 'Edit Product'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Product Name*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 16),
              Obx(() => DropdownButtonFormField<String>(
                value: selectedCategory.value,
                decoration: InputDecoration(
                  labelText: 'Category*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                items: availableCategories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  if (newValue != null) {
                    selectedCategory.value = newValue;
                  }
                },
              )),
              const SizedBox(height: 16),
              TextField(
                controller: supplierIdController,
                decoration: InputDecoration(
                  labelText: 'Supplier ID*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: priceController,
                decoration: InputDecoration(
                  labelText: 'Price*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: distributorPriceController,
                decoration: InputDecoration(
                  labelText: 'Distributor Price*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: retailerPriceController,
                decoration: InputDecoration(
                  labelText: 'Retailer Price*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: wholesalerPriceController,
                decoration: InputDecoration(
                  labelText: 'Wholesaler Price*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: stockController,
                decoration: InputDecoration(
                  labelText: 'Stock Quantity*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 16),
              TextField(
                controller: minOrderQuantityController,
                decoration: InputDecoration(
                  labelText: 'Minimum Order Quantity*',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                ),
                keyboardType: TextInputType.number,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              // Validate required fields
              if (nameController.text.isEmpty ||
                  priceController.text.isEmpty ||
                  distributorPriceController.text.isEmpty ||
                  retailerPriceController.text.isEmpty ||
                  wholesalerPriceController.text.isEmpty ||
                  stockController.text.isEmpty ||
                  minOrderQuantityController.text.isEmpty ||
                  supplierIdController.text.isEmpty) {
                showErrorSnackbar('Validation Error', 'Please fill in all required fields');
                return;
              }

              // Parse numeric values
              final price = double.tryParse(priceController.text);
              final distributorPrice = double.tryParse(distributorPriceController.text);
              final retailerPrice = double.tryParse(retailerPriceController.text);
              final wholesalerPrice = double.tryParse(wholesalerPriceController.text);
              final stock = int.tryParse(stockController.text);
              final minOrderQuantity = int.tryParse(minOrderQuantityController.text);

              if (price == null || distributorPrice == null ||
                  retailerPrice == null || wholesalerPrice == null ||
                  stock == null || minOrderQuantity == null) {
                showErrorSnackbar('Validation Error', 'Please enter valid numbers');
                return;
              }

              final newProduct = Product(
                productId: product?.productId ?? DateTime.now().millisecondsSinceEpoch.toString(),
                name: nameController.text,
                category: selectedCategory.value,
                price: price,
                distributorPrice: distributorPrice,
                retailerPrice: retailerPrice,
                wholesalerPrice: wholesalerPrice,
                stock: stock,
                minimumOrderQuantity: minOrderQuantity,
                supplierId: supplierIdController.text,
                warehouseId: warehouseId,
              );

              if (product == null) {
                await addProduct(newProduct);
              } else {
                await updateProduct(newProduct);
              }
              Get.back();
            },
            child: Text(product == null ? 'Add Product' : 'Update Product'),
          ),
        ],
      ),
    );
  }

  void showDeleteConfirmationDialog(Product product) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Confirm Deletion'),
        content: Text('Delete product "${product.name}"? This cannot be undone.'),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () async {
              await deleteProduct(product.productId);
              Get.back();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void showSuccessSnackbar(String message) {
    Get.snackbar(
      'Success',
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.green.withValues(alpha: 13),
      colorText: Colors.white,
    );
  }

  void showErrorSnackbar(String title, String message) {
    Get.snackbar(
      title,
      message,
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.red.withValues(alpha: 13),
      colorText: Colors.white,
    );
  }
}