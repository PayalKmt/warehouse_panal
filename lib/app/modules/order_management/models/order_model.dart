class Order {
  final String orderId;
  final List<Map<String, dynamic>> products;
  final String storeId;
  final String warehouseId;
  final double totalAmount;
  final String status;
  final Map<String, dynamic> estimatedDeliveryTime;
  final String paymentMethod;
  final String? deliveryAgentId;
  final String createdAt;
  final String updatedAt;
  final Map<String, dynamic>? storeInfo;

  Order({
    required this.orderId,
    required this.products,
    required this.storeId,
    required this.warehouseId,
    required this.totalAmount,
    required this.status,
    required this.estimatedDeliveryTime,
    required this.paymentMethod,
    this.deliveryAgentId,
    required this.createdAt,
    required this.updatedAt,
    this.storeInfo,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      orderId: json['orderId'],
      products: List<Map<String, dynamic>>.from(json['products']),
      storeId: json['storeId'],
      warehouseId: json['warehouseId'],
      totalAmount: json['totalAmount']?.toDouble() ?? 0.0,
      status: json['status'],
      estimatedDeliveryTime: Map<String, dynamic>.from(json['estimatedDeliveryTime']),
      paymentMethod: json['paymentMethod'],
      deliveryAgentId: json['deliveryAgentId'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      storeInfo: json['storeInfo'] != null
          ? Map<String, dynamic>.from(json['storeInfo'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'orderId': orderId,
      'products': products,
      'storeId': storeId,
      'warehouseId': warehouseId,
      'totalAmount': totalAmount,
      'status': status,
      'estimatedDeliveryTime': estimatedDeliveryTime,
      'paymentMethod': paymentMethod,
      'deliveryAgentId': deliveryAgentId,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      'storeInfo': storeInfo,
    };
  }
}