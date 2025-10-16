import 'package:cloud_firestore/cloud_firestore.dart';

class PromoCode {
  final String promoCodeId;
  final String code;
  final double discountPercentage;
  final DateTime startDate;
  final DateTime endDate;
  final String warehouseId;
  final int? usageLimit;
  final List<String> productIds;

  PromoCode({
    required this.promoCodeId,
    required this.code,
    required this.discountPercentage,
    required this.startDate,
    required this.endDate,
    required this.warehouseId,
    this.usageLimit,
    this.productIds = const [],
  });

  factory PromoCode.fromJson(Map<String, dynamic> json) {
    return PromoCode(
      promoCodeId: json['promoCodeId'] as String,
      code: json['code'] as String,
      discountPercentage: (json['discountPercentage'] as num).toDouble(),
      startDate: _parseTimestamp(json['startDate']),
      endDate: _parseTimestamp(json['endDate']),
      warehouseId: json['warehouseId'] as String,
      usageLimit: json['usageLimit'] as int?,
      productIds: List<String>.from(json['productIds'] ?? []),
    );
  }

  static DateTime _parseTimestamp(dynamic timestamp) {
    if (timestamp is Timestamp) {
      return timestamp.toDate();
    } else if (timestamp is DateTime) {
      return timestamp;
    } else if (timestamp is String) {
      return DateTime.parse(timestamp);
    } else if (timestamp is Map && timestamp['_seconds'] != null) {
      return DateTime.fromMillisecondsSinceEpoch(timestamp['_seconds'] * 1000);
    }
    throw Exception('Invalid timestamp format');
  }

  Map<String, dynamic> toJson() {
    return {
      'promoCodeId': promoCodeId,
      'code': code,
      'discountPercentage': discountPercentage,
      'startDate': startDate.toUtc().toIso8601String(), // Handle date conversion
      'endDate': endDate.toUtc().toIso8601String(),
      'warehouseId': warehouseId,
      if (usageLimit != null) 'usageLimit': usageLimit,
      'productIds': productIds,
    };
  }

  PromoCode copyWith({
    String? promoCodeId,
    String? code,
    double? discountPercentage,
    DateTime? startDate,
    DateTime? endDate,
    String? warehouseId,
    int? usageLimit,
    List<String>? productIds,
  }) {
    return PromoCode(
      promoCodeId: promoCodeId ?? this.promoCodeId,
      code: code ?? this.code,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      warehouseId: warehouseId ?? this.warehouseId,
      usageLimit: usageLimit ?? this.usageLimit,
      productIds: productIds ?? this.productIds,
    );
  }

  bool get isValidDateRange => endDate.isAfter(startDate);

  bool get isActive {
    final now = DateTime.now();
    return now.isAfter(startDate) && now.isBefore(endDate);
  }
}