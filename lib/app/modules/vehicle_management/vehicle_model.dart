class Vehicle {
  final String vehicleId;
  final String warehouseId;
  final String? agentId;
  final String vehicleType;
  final double vehicleCapacity;
  final double currentLoad;
  final String? licensePlate;
  final Location? currentLocation;
  final Routes? route;
  final String status;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Vehicle({
    required this.vehicleId,
    required this.warehouseId,
    this.agentId,
    required this.vehicleType,
    required this.vehicleCapacity,
    this.currentLoad = 0.0,
    this.licensePlate,
    this.currentLocation,
    this.route,
    this.status = 'available',
    this.createdAt,
    this.updatedAt,
  });

  factory Vehicle.fromJson(Map<String, dynamic> json) {
    return Vehicle(
      vehicleId: json['vehicleId']?.toString() ?? '',
      warehouseId: json['warehouseId']?.toString() ?? '',
      agentId: json['agentId']?.toString(),
      vehicleType: json['vehicleType']?.toString() ?? 'bike',
      vehicleCapacity: (json['vehicleCapacity'] as num?)?.toDouble() ?? 0.0,
      currentLoad: (json['currentLoad'] as num?)?.toDouble() ?? 0.0, // Fixed null handling
      licensePlate: json['licensePlate']?.toString(),
      currentLocation: json['currentLocation'] != null && json['currentLocation'] is Map
          ? Location.fromJson(json['currentLocation'])
          : null,
      route: json['route'] != null && json['route'] is Map
          ? Routes.fromJson(json['route'])
          : null,
      status: json['status']?.toString() ?? 'available',
      createdAt: json['createdAt'] != null
          ? DateTime.tryParse(json['createdAt'].toString())
          : null,
      updatedAt: json['updatedAt'] != null
          ? DateTime.tryParse(json['updatedAt'].toString())
          : null,
    );
  }

  Map<String, dynamic> toJson() => {
    'vehicleId': vehicleId,
    'warehouseId': warehouseId,
    'agentId': agentId,
    'vehicleType': vehicleType,
    'vehicleCapacity': vehicleCapacity,
    'currentLoad': currentLoad,
    'licensePlate': licensePlate,
    'currentLocation': currentLocation?.toJson(),
    'route': route?.toJson(),
    'status': status,
    'createdAt': createdAt?.toIso8601String(),
    'updatedAt': updatedAt?.toIso8601String(),
  };

  Vehicle copyWith({
    String? vehicleId,
    String? warehouseId,
    String? agentId,
    String? vehicleType,
    double? vehicleCapacity,
    double? currentLoad,
    String? licensePlate,
    Location? currentLocation,
    Routes? route,
    String? status,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Vehicle(
      vehicleId: vehicleId ?? this.vehicleId,
      warehouseId: warehouseId ?? this.warehouseId,
      agentId: agentId ?? this.agentId,
      vehicleType: vehicleType ?? this.vehicleType,
      vehicleCapacity: vehicleCapacity ?? this.vehicleCapacity,
      currentLoad: currentLoad ?? this.currentLoad,
      licensePlate: licensePlate ?? this.licensePlate,
      currentLocation: currentLocation ?? this.currentLocation,
      route: route ?? this.route,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}

class Location {
  final double latitude;
  final double longitude;

  Location({
    required this.latitude,
    required this.longitude,
  });

  factory Location.fromJson(Map<String, dynamic> json) {
    return Location(
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0.0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0.0,
    );
  }

  Map<String, dynamic> toJson() => {
    'latitude': latitude,
    'longitude': longitude,
  };
}

class Routes {
  final String street;
  final String city;

  Routes({
    required this.street,
    required this.city,
  });

  factory Routes.fromJson(Map<String, dynamic> json) {
    return Routes(
      street: json['street']?.toString() ?? '',
      city: json['city']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
    'street': street,
    'city': city,
  };
}