class WarehouseDetailsModel {
  String warehouseName;
  String address;
  String warehouseCode;
  String city;
  String capacity;
  String state;
  String warehouseType;
  String pinCode;
  String operationalHours;
  String country;
  String? productCategories; // Made optional to match schema
  String contactNumberDisplay;
  String contactNumberVerified;
  String? gstNumber; // Made optional
  String? panNumber; // Made optional
  String? productListFilePath;
  String? companyPANFilePath;
  String? companyGSTFilePath;
  String? logoFilePath;

  WarehouseDetailsModel({
    required this.warehouseName,
    required this.address,
    required this.warehouseCode,
    required this.city,
    required this.capacity,
    required this.state,
    required this.warehouseType,
    required this.pinCode,
    required this.operationalHours,
    required this.country,
    required this.contactNumberDisplay,
    required this.contactNumberVerified,
    this.productCategories,
    this.gstNumber,
    this.panNumber,
    this.productListFilePath,
    this.companyPANFilePath,
    this.companyGSTFilePath,
    this.logoFilePath,
  });

  // Empty factory constructor for initialization
  factory WarehouseDetailsModel.empty() {
    return WarehouseDetailsModel(
      warehouseName: '',
      address: '',
      warehouseCode: '',
      city: '',
      capacity: '',
      state: '',
      warehouseType: '',
      pinCode: '',
      operationalHours: '',
      country: '',
      contactNumberDisplay: '',
      contactNumberVerified: '',
    );
  }

  // Factory method to create from JSON
  factory WarehouseDetailsModel.fromJson(Map<String, dynamic> json) {
    return WarehouseDetailsModel(
      warehouseName: json['warehouseName'] ?? '',
      address: json['address'] ?? '',
      warehouseCode: json['warehouseCode'] ?? '',
      city: json['city'] ?? '',
      capacity: json['capacity'] ?? '',
      state: json['state'] ?? '',
      warehouseType: json['warehouseType'] ?? '',
      pinCode: json['pinCode'] ?? '',
      operationalHours: json['operationalHours'] ?? '',
      country: json['country'] ?? '',
      contactNumberDisplay: json['contactNumberDisplay'] ?? '',
      contactNumberVerified: json['contactNumberVerified'] ?? '',
      productCategories: json['productCategories'],
      gstNumber: json['gstNumber'],
      panNumber: json['panNumber'],
      productListFilePath: json['productListFilePath'],
      companyPANFilePath: json['companyPANFilePath'],
      companyGSTFilePath: json['companyGSTFilePath'],
      logoFilePath: json['logoFilePath'],
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() => {
    'warehouseName': warehouseName,
    'address': address,
    'warehouseCode': warehouseCode,
    'city': city,
    'capacity': capacity,
    'state': state,
    'warehouseType': warehouseType,
    'pinCode': pinCode,
    'operationalHours': operationalHours,
    'country': country,
    'productCategories': productCategories,
    'contactNumberDisplay': contactNumberDisplay,
    'contactNumberVerified': contactNumberVerified,
    'gstNumber': gstNumber,
    'panNumber': panNumber,
    'productListFilePath': productListFilePath,
    'companyPANFilePath': companyPANFilePath,
    'companyGSTFilePath': companyGSTFilePath,
    'logoFilePath': logoFilePath,
  };

  // Copy with method for easy updates
  WarehouseDetailsModel copyWith({
    String? warehouseName,
    String? address,
    String? warehouseCode,
    String? city,
    String? capacity,
    String? state,
    String? warehouseType,
    String? pinCode,
    String? operationalHours,
    String? country,
    String? productCategories,
    String? contactNumberDisplay,
    String? contactNumberVerified,
    String? gstNumber,
    String? panNumber,
    String? productListFilePath,
    String? companyPANFilePath,
    String? companyGSTFilePath,
    String? logoFilePath,
  }) {
    return WarehouseDetailsModel(
      warehouseName: warehouseName ?? this.warehouseName,
      address: address ?? this.address,
      warehouseCode: warehouseCode ?? this.warehouseCode,
      city: city ?? this.city,
      capacity: capacity ?? this.capacity,
      state: state ?? this.state,
      warehouseType: warehouseType ?? this.warehouseType,
      pinCode: pinCode ?? this.pinCode,
      operationalHours: operationalHours ?? this.operationalHours,
      country: country ?? this.country,
      contactNumberDisplay: contactNumberDisplay ?? this.contactNumberDisplay,
      contactNumberVerified: contactNumberVerified ?? this.contactNumberVerified,
      productCategories: productCategories ?? this.productCategories,
      gstNumber: gstNumber ?? this.gstNumber,
      panNumber: panNumber ?? this.panNumber,
      productListFilePath: productListFilePath ?? this.productListFilePath,
      companyPANFilePath: companyPANFilePath ?? this.companyPANFilePath,
      companyGSTFilePath: companyGSTFilePath ?? this.companyGSTFilePath,
      logoFilePath: logoFilePath ?? this.logoFilePath,
    );
  }

  // Validation methods based on Zod schema
  bool validateWarehouseName() => warehouseName.isNotEmpty;
  bool validateAddress() => address.isNotEmpty;
  bool validateWarehouseCode() => warehouseCode.isNotEmpty;
  bool validateCity() => city.isNotEmpty;
  bool validateCapacity() => capacity.isNotEmpty && RegExp(r'^\d+$').hasMatch(capacity);
  bool validateState() => state.isNotEmpty;
  bool validateWarehouseType() => warehouseType.isNotEmpty;
  bool validatePinCode() => pinCode.isNotEmpty && RegExp(r'^\d{6}$').hasMatch(pinCode);
  bool validateOperationalHours() => operationalHours.isNotEmpty;
  bool validateCountry() => country.isNotEmpty;
  bool validateContactNumberDisplay() => contactNumberDisplay.isNotEmpty && RegExp(r'^\d+$').hasMatch(contactNumberDisplay);
  bool validateContactNumberVerified() => contactNumberVerified.isNotEmpty && RegExp(r'^\d+$').hasMatch(contactNumberVerified);

  // Check if all required fields are valid
  bool get isValid {
    return validateWarehouseName() &&
        validateAddress() &&
        validateWarehouseCode() &&
        validateCity() &&
        validateCapacity() &&
        validateState() &&
        validateWarehouseType() &&
        validatePinCode() &&
        validateOperationalHours() &&
        validateCountry() &&
        validateContactNumberDisplay() &&
        validateContactNumberVerified();
  }

  // Get validation errors
  List<String> get validationErrors {
    final errors = <String>[];
    if (!validateWarehouseName()) errors.add('Warehouse Name is required.');
    if (!validateAddress()) errors.add('Address is required.');
    if (!validateWarehouseCode()) errors.add('Warehouse Code is required.');
    if (!validateCity()) errors.add('City is required.');
    if (!validateCapacity()) {
      if (capacity.isEmpty) {
        errors.add('Capacity (SQFT) is required.');
      } else {
        errors.add('Capacity must be a number.');
      }
    }
    if (!validateState()) errors.add('State is required.');
    if (!validateWarehouseType()) errors.add('Warehouse Type is required.');
    if (!validatePinCode()) {
      if (pinCode.isEmpty) {
        errors.add('Pin Code is required.');
      } else {
        errors.add('Pin Code must be 6 digits.');
      }
    }
    if (!validateOperationalHours()) errors.add('Operational Hours are required.');
    if (!validateCountry()) errors.add('Country is required.');
    if (!validateContactNumberDisplay()) {
      if (contactNumberDisplay.isEmpty) {
        errors.add('Display Contact Number is required.');
      } else {
        errors.add('Contact number must be digits.');
      }
    }
    if (!validateContactNumberVerified()) {
      if (contactNumberVerified.isEmpty) {
        errors.add('Verified Contact Number is required.');
      } else {
        errors.add('Contact number must be digits.');
      }
    }
    return errors;
  }

  @override
  String toString() {
    return 'WarehouseDetailsModel(warehouseName: $warehouseName, city: $city, state: $state, country: $country)';
  }
}