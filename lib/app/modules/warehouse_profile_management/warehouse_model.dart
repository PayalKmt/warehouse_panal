class Warehouse {
  final String warehouseId;
  final String warehouseName;
  final String address;
  final String city;
  final String state;
  final String pinCode;
  final String country;
  final String capacity;
  final String warehouseType;
  final String operationalHours;
  final String contactNumberDisplay;
  final String gstNumber;
  final String panNumber;
  final String logoUrl;
  final SubscriptionPlan subscriptionPlan;
  final List<WarehouseUser> users;
  final DateTime createdAt;
  final DateTime updatedAt;

  Warehouse({
    required this.warehouseId,
    required this.warehouseName,
    required this.address,
    required this.city,
    required this.state,
    required this.pinCode,
    required this.country,
    required this.capacity,
    required this.warehouseType,
    required this.operationalHours,
    required this.contactNumberDisplay,
    required this.gstNumber,
    required this.panNumber,
    required this.logoUrl,
    required this.subscriptionPlan,
    required this.users,
    required this.createdAt,
    required this.updatedAt,
  });

  factory Warehouse.fromJson(Map<String, dynamic> json) {
    final details = json['warehouseDetails'] ?? {};
    return Warehouse(
      warehouseId: json['warehouseId'],
      warehouseName: details['warehouseName'],
      address: details['address'],
      city: details['city'],
      state: details['state'],
      pinCode: details['pinCode'],
      country: details['country'],
      capacity: details['capacity'],
      warehouseType: details['warehouseType'],
      operationalHours: details['operationalHours'],
      contactNumberDisplay: details['contactNumberDisplay'],
      gstNumber: details['gstNumber'] ?? '',
      panNumber: details['panNumber'] ?? '',
      logoUrl: details['logoFilePath'] ?? '',
      subscriptionPlan: SubscriptionPlan.fromJson(json['subscriptionPlan']),
      users: (json['userAssignments'] as List).map((user) => WarehouseUser.fromJson(user)).toList(),
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

}

class SubscriptionPlan {
  final String planName;
  final double price;
  final String billingCycle;
  final DateTime startDate;
  final DateTime? endDate;
  final int maxUsers;
  final int maxOrders;
  final List<String> features;
  final String status;
  final bool autoRenew;

  SubscriptionPlan({
    required this.planName,
    required this.price,
    required this.billingCycle,
    required this.startDate,
    this.endDate,
    required this.maxUsers,
    required this.maxOrders,
    required this.features,
    required this.status,
    required this.autoRenew,
  });

  factory SubscriptionPlan.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlan(
      planName: json['planName'],
      price: json['price'].toDouble(),
      billingCycle: json['billingCycle'],
      startDate: DateTime.parse(json['startDate']),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      maxUsers: json['maxUsers'],
      maxOrders: json['maxOrders'],
      features: List<String>.from(json['features']),
      status: json['status'],
      autoRenew: json['autoRenew'],
    );
  }
}

class WarehouseUser {
  final String userName;
  final String phoneNumber;
  final String userType;
  final String role;

  WarehouseUser({
    required this.userName,
    required this.phoneNumber,
    required this.userType,
    required this.role,
  });

  factory WarehouseUser.fromJson(Map<String, dynamic> json) {
    return WarehouseUser(
      userName: json['userName'],
      phoneNumber: json['phoneNumber'],
      userType: json['userType'],
      role: json['role'],
    );
  }
}