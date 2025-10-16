class SubscriptionPlanModel {
  String planName;
  double price;
  String billingCycle;
  DateTime? _startDate;
  DateTime? _endDate;
  int? maxUsers;
  int? maxOrders;
  List<String> features;
  String status;
  bool autoRenew;
  String? promocode;
  String? paymentMethodId;
  List<String> allowedUserRoles;

  // Getters and setters for date fields (UTC conversion)
  DateTime? get startDate => _startDate;
  set startDate(DateTime? date) {
    _startDate = date?.toUtc();
  }

  DateTime? get endDate => _endDate;
  set endDate(DateTime? date) {
    _endDate = date?.toUtc();
  }

  SubscriptionPlanModel({
    required this.planName,
    required this.price,
    required this.billingCycle,
    DateTime? startDate,
    DateTime? endDate,
    this.maxUsers,
    this.maxOrders,
    this.features = const [],
    this.status = 'pending',
    this.autoRenew = true,
    this.promocode,
    this.paymentMethodId,
    this.allowedUserRoles = const ['warehouseManager', 'supplier', 'deliveryAgent'],
  }) {
    this.startDate = startDate;
    this.endDate = endDate;
  }

  // Factory method to create from JSON
  factory SubscriptionPlanModel.fromJson(Map<String, dynamic> json) {
    return SubscriptionPlanModel(
      planName: json['planName'] ?? '',
      price: (json['price'] ?? 0).toDouble(),
      billingCycle: json['billingCycle'] ?? '',
      startDate: json['startDate'] != null ? DateTime.parse(json['startDate']).toUtc() : null,
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']).toUtc() : null,
      maxUsers: json['maxUsers'],
      maxOrders: json['maxOrders'],
      features: List<String>.from(json['features'] ?? []),
      status: json['status'] ?? 'pending',
      autoRenew: json['autoRenew'] ?? true,
      promocode: json['promocode'],
      paymentMethodId: json['paymentMethodId'],
      allowedUserRoles: List<String>.from(json['allowedUserRoles'] ?? ['warehouseManager', 'supplier', 'deliveryAgent']),
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() => {
    'planName': planName,
    'price': price,
    'billingCycle': billingCycle,
    'startDate': startDate?.toIso8601String(),
    'endDate': endDate?.toIso8601String(),
    'maxUsers': maxUsers,
    'maxOrders': maxOrders,
    'features': features,
    'status': status,
    'autoRenew': autoRenew,
    'promocode': promocode,
    'paymentMethodId': paymentMethodId,
    'allowedUserRoles': allowedUserRoles,
  };

  // Helper method to check if subscription is active
  bool get isActive => status == 'active';

  // Helper method to check if subscription has expired
  bool get isExpired => endDate != null && endDate!.isBefore(DateTime.now().toUtc());

  // Helper method to get total users allowed (maxUsers if set, otherwise calculate)
  int get totalAllowedUsers => maxUsers ?? 1;

  // Validation methods
  bool validatePlanName() => planName.isNotEmpty && ['basic', 'premium', 'enterprise'].contains(planName);
  bool validatePrice() => price >= 0;
  bool validateBillingCycle() => billingCycle.isNotEmpty && ['monthly', 'quarterly', 'yearly'].contains(billingCycle);
  bool validateMaxUsers() => maxUsers == null || maxUsers! >= 1;
  bool validateMaxOrders() => maxOrders == null || maxOrders! >= 0;
  bool validateStatus() => ['active', 'pending', 'suspended', 'canceled'].contains(status);

  // Check if all required fields are valid
  bool get isValid {
    return validatePlanName() &&
        validatePrice() &&
        validateBillingCycle() &&
        validateMaxUsers() &&
        validateMaxOrders() &&
        validateStatus();
  }

  // Get validation errors
  List<String> get validationErrors {
    final errors = <String>[];
    if (!validatePlanName()) {
      if (planName.isEmpty) {
        errors.add('Plan name is required');
      } else {
        errors.add('Invalid plan name');
      }
    }
    if (!validatePrice()) {
      errors.add('Price must be a non-negative number');
    }
    if (!validateBillingCycle()) {
      if (billingCycle.isEmpty) {
        errors.add('Billing cycle is required');
      } else {
        errors.add('Invalid billing cycle');
      }
    }
    if (!validateMaxUsers()) {
      errors.add('Must have at least 1 user');
    }
    if (!validateMaxOrders()) {
      errors.add('Cannot be negative');
    }
    if (!validateStatus()) {
      errors.add('Invalid status');
    }
    return errors;
  }

  @override
  String toString() {
    return 'SubscriptionPlanModel(planName: $planName, price: $price, billingCycle: $billingCycle, status: $status)';
  }

  // Copy with method for easy updates
  SubscriptionPlanModel copyWith({
    String? planName,
    double? price,
    String? billingCycle,
    DateTime? startDate,
    DateTime? endDate,
    int? maxUsers,
    int? maxOrders,
    List<String>? features,
    String? status,
    bool? autoRenew,
    String? promocode,
    String? paymentMethodId,
    List<String>? allowedUserRoles,
  }) {
    return SubscriptionPlanModel(
      planName: planName ?? this.planName,
      price: price ?? this.price,
      billingCycle: billingCycle ?? this.billingCycle,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      maxUsers: maxUsers ?? this.maxUsers,
      maxOrders: maxOrders ?? this.maxOrders,
      features: features ?? this.features,
      status: status ?? this.status,
      autoRenew: autoRenew ?? this.autoRenew,
      promocode: promocode ?? this.promocode,
      paymentMethodId: paymentMethodId ?? this.paymentMethodId,
      allowedUserRoles: allowedUserRoles ?? this.allowedUserRoles,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is SubscriptionPlanModel &&
        other.planName == planName &&
        other.price == price &&
        other.billingCycle == billingCycle &&
        other.startDate == startDate &&
        other.endDate == endDate &&
        other.maxUsers == maxUsers &&
        other.maxOrders == maxOrders &&
        other.status == status &&
        other.autoRenew == autoRenew;
  }

  @override
  int get hashCode {
    return planName.hashCode ^
    price.hashCode ^
    billingCycle.hashCode ^
    startDate.hashCode ^
    endDate.hashCode ^
    maxUsers.hashCode ^
    maxOrders.hashCode ^
    status.hashCode ^
    autoRenew.hashCode;
  }
}