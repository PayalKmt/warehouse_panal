class Product {
  String productId;
  String name;
  String category;
  double price; // Base selling price
  double distributorPrice;
  double retailerPrice;
  double wholesalerPrice;
  int stock; // Current quantity in stock
  int minimumOrderQuantity;
  String? supplierId;
  String warehouseId;
  String? promoCodeId; // Nullable promo code reference

  Product({
    required this.productId,
    required this.name,
    required this.category,
    required this.price,
    required this.distributorPrice,
    required this.retailerPrice,
    required this.wholesalerPrice,
    required this.stock,
    required this.minimumOrderQuantity,
    this.supplierId,
    required this.warehouseId,
    this.promoCodeId,
  });

  // Factory constructor for creating a Product from a map (e.g., from JSON)
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      productId: json['productId'] ?? '',
      name: json['name'] ?? '',
      category: json['category'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      distributorPrice: (json['distributorPrice'] ?? 0).toDouble(),
      retailerPrice: (json['retailerPrice'] ?? 0).toDouble(),
      wholesalerPrice: (json['wholesalerPrice'] ?? 0).toDouble(),
      stock: json['stock'] ?? 0,
      minimumOrderQuantity: json['minimumOrderQuantity'] ?? 0,
      supplierId: json['supplierId'], // nullable
      warehouseId: json['warehouseId'] ?? '',
      promoCodeId: json['promoCodeId'], // nullable
    );
  }

  // Method for converting a Product to a map (e.g., for sending to JSON)
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'name': name,
      'category': category,
      'price': price,
      'distributorPrice': distributorPrice,
      'retailerPrice': retailerPrice,
      'wholesalerPrice': wholesalerPrice,
      'stock': stock,
      'minimumOrderQuantity': minimumOrderQuantity,
      if(supplierId != null) 'supplierId': supplierId,
      'warehouseId': warehouseId,
      if (promoCodeId != null) 'promoCodeId': promoCodeId,
    };
  }

  // Copy with method for immutable updates
  Product copyWith({
    String? productId,
    String? name,
    String? category,
    double? price,
    double? distributorPrice,
    double? retailerPrice,
    double? wholesalerPrice,
    int? stock,
    int? minimumOrderQuantity,
    String? supplierId,
    String? warehouseId,
    String? promoCodeId,
  }) {
    return Product(
      productId: productId ?? this.productId,
      name: name ?? this.name,
      category: category ?? this.category,
      price: price ?? this.price,
      distributorPrice: distributorPrice ?? this.distributorPrice,
      retailerPrice: retailerPrice ?? this.retailerPrice,
      wholesalerPrice: wholesalerPrice ?? this.wholesalerPrice,
      stock: stock ?? this.stock,
      minimumOrderQuantity: minimumOrderQuantity ?? this.minimumOrderQuantity,
      supplierId: supplierId ?? this.supplierId,
      warehouseId: warehouseId ?? this.warehouseId,
      promoCodeId: promoCodeId ?? this.promoCodeId,
    );
  }
}