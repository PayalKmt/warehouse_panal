class ProductItem {
  final String productId;
  final int quantity;
  final double price;

  ProductItem({
    required this.productId,
    required this.quantity,
    required this.price,
  });

  factory ProductItem.fromJson(Map<String, dynamic> json) {
    return ProductItem(
      productId: json['productId'] as String,
      quantity: json['quantity'] as int,
      price: (json['price'] as num).toDouble(), // Handle both int and double
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'quantity': quantity,
      'price': price,
    };
  }

  // Optional: Add validation method to match Zod schema constraints
  void validate() {
    if (productId.isEmpty) {
      throw ArgumentError('Product ID is required');
    }
    if (quantity <= 0) {
      throw ArgumentError('Quantity must be positive');
    }
    if (price <= 0) {
      throw ArgumentError('Price must be positive');
    }
  }
}