import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../modules/product_management/product_model.dart';
import '../config/api_config.dart';


class ProductApiService {
  final http.Client client;

  ProductApiService({required this.client});

  Future<List<Product>> getProducts(String warehouseId) async {
    try {
      final response = await client.get(
        Uri.parse('${ApiConfig.getProducts}/$warehouseId'),
        headers: {'Content-Type': 'application/json'},
      );
      print(response.body);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((json) => Product.fromJson(json)).toList();
      }
      throw Exception('Failed to load products: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<Product> addProduct(Product product) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.createProduct),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(product.toJson()),
      );

      if (response.statusCode == 201) {
        return Product.fromJson(json.decode(response.body));
      }
      throw Exception('Failed to add product: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to add product: $e');
    }
  }

  Future<Product> updateProduct(Product product) async {
    try {
      final response = await client.put(
        Uri.parse(ApiConfig.updateProduct),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(product.toJson()),
      );

      if (response.statusCode == 200) {
        return Product.fromJson(json.decode(response.body));
      }
      throw Exception('Failed to update product: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to update product: $e');
    }
  }

  Future<void> deleteProduct(String productId) async {
    try {
      final response = await client.delete(
        Uri.parse('${ApiConfig.deleteProduct}/$productId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete product: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete product: $e');
    }
  }

  Future<void> assignPromoCode(String productId, String promoCodeId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.assignToProduct),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'productId': productId,
          'promoCodeId': promoCodeId,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to assign promo code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to assign promo code: $e');
    }
  }

  Future<void> unassignPromoCode(String productId, String promoCodeId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.unassignToProduct),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'productId': productId,
          'promoCodeId': promoCodeId,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to unassign promo code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to unassign promo code: $e');
    }
  }
}