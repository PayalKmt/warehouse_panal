import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../modules/promotional_management/promo_code_model.dart';
import '../config/api_config.dart';

class PromoCodeApiService {
  final http.Client client;

  PromoCodeApiService({required this.client});

  Future<List<PromoCode>> getPromoCodes(String warehouseId) async {
    try {
      final response = await client.get(
        Uri.parse('${ApiConfig.getPromoCodes}/$warehouseId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        return List<PromoCode>.from(
            data.map((promo) => PromoCode.fromJson(promo)));
      }
      print('Failed to load promo codes: ${response.statusCode}');
      throw Exception('Failed to load promo codes: ${response.statusCode}');
    } catch (e) {
      print(e);
      throw Exception('Failed to load promo codes: $e');
    }
  }

  Future<PromoCode> createPromoCode(PromoCode promoCode) async {
    try {
      if (!promoCode.isValidDateRange) {
        throw Exception('End date must be after start date');
      }

      final response = await client.post(
        Uri.parse(ApiConfig.createPromoCode),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(promoCode.toJson()),
      );

      if (response.statusCode == 201) {
        return PromoCode.fromJson(json.decode(response.body));
      }

      throw Exception('Failed to create promo code: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to create promo code: $e');
    }
  }

  Future<PromoCode> updatePromoCode(String promoCodeId, PromoCode promoCode) async {
    try {
      if (!promoCode.isValidDateRange) {
        throw Exception('End date must be after start date');
      }

      String url = '${ApiConfig.updatePromoCode}/$promoCodeId'; // Replace with your actual API endpoint}'
      final response = await client.put(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(promoCode.toJson()),
      );

      print(response.body);
      if (response.statusCode == 200) {
        return PromoCode.fromJson(json.decode(response.body));
      }
      throw Exception('Failed to update promo code: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to update promo code: $e');
    }
  }

  Future<void> deletePromoCode(String promoCodeId) async {
    try {
      final response = await client.delete(
        Uri.parse('${ApiConfig.deletePromoCode}/$promoCodeId'), // Using deleteWarehouseUser endpoint as per your ApiConfig
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete promo code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete promo code: $e');
    }
  }

  Future<PromoCode?> validatePromoCode(String code, String warehouseId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.validatePromoCode),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'code': code,
          'warehouseId': warehouseId,
        }),
      );

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data != null) {
          return PromoCode.fromJson(data);
        }
        return null;
      }
      throw Exception('Failed to validate promo code: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to validate promo code: $e');
    }
  }

  Future<void> assignToProduct(String promoCodeId, String productId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.assignToProduct),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'promoCodeId': promoCodeId,
          'productId': productId,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to assign promo code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to assign promo code: $e');
    }
  }

  Future<void> unassignFromProduct(String promoCodeId, String productId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.unassignToProduct),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'promoCodeId': promoCodeId,
          'productId': productId,
        }),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to unassign promo code: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to unassign promo code: $e');
    }
  }

  Future<void> incrementUsage(String promoCodeId) async {
    try {
      final response = await client.post(
        Uri.parse('${ApiConfig.incrementUsage}/$promoCodeId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to increment usage: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to increment usage: $e');
    }
  }
}