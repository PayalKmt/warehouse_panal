class UserAssignmentModel {
  String userName;
  String phoneNumber;
  String userType;
  String role; // Changed to String to match enum values

  UserAssignmentModel({
    required this.userName,
    required this.phoneNumber,
    required this.userType,
    required this.role,
  });

  // Empty factory constructor for initialization
  factory UserAssignmentModel.empty() {
    return UserAssignmentModel(
      userName: '',
      phoneNumber: '',
      userType: '',
      role: 'warehouseManager', // Default role
    );
  }

  // Factory method to create from JSON
  factory UserAssignmentModel.fromJson(Map<String, dynamic> json) {
    return UserAssignmentModel(
      userName: json['userName'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      userType: json['userType'] ?? '',
      role: json['role'] ?? 'warehouseManager',
    );
  }

  // Convert to JSON
  Map<String, dynamic> toJson() => {
    'userName': userName,
    'phoneNumber': phoneNumber,
    'userType': userType,
    'role': role,
  };

  // Copy with method for easy updates
  UserAssignmentModel copyWith({
    String? userName,
    String? phoneNumber,
    String? userType,
    String? role,
  }) {
    return UserAssignmentModel(
      userName: userName ?? this.userName,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      userType: userType ?? this.userType,
      role: role ?? this.role,
    );
  }

  // Validation methods based on Zod schema
  bool validateUserName() => userName.isNotEmpty;
  bool validatePhoneNumber() => phoneNumber.isNotEmpty && RegExp(r'^\d+$').hasMatch(phoneNumber);
  bool validateUserType() => userType.isNotEmpty;
  bool validateRole() => role.isNotEmpty && ['warehouseManager', 'supplier', 'deliveryAgent'].contains(role);

  // Check if all required fields are valid
  bool get isValid {
    return validateUserName() &&
        validatePhoneNumber() &&
        validateUserType() &&
        validateRole();
  }

  // Get validation errors
  List<String> get validationErrors {
    final errors = <String>[];
    if (!validateUserName()) errors.add('User Name is required.');
    if (!validatePhoneNumber()) {
      if (phoneNumber.isEmpty) {
        errors.add('Phone Number is required.');
      } else {
        errors.add('Phone number must be digits.');
      }
    }
    if (!validateUserType()) errors.add('User Type is required.');
    if (!validateRole()) errors.add('Role must be one of: warehouseManager, supplier, deliveryAgent.');
    return errors;
  }

  // Helper getters for role display
  String get roleDisplayText {
    switch (role) {
      case 'warehouseManager':
        return 'Warehouse Manager';
      case 'supplier':
        return 'Supplier';
      case 'deliveryAgent':
        return 'Delivery Agent';
      default:
        return role;
    }
  }

  // Helper getter for user type options (you can customize this)
  static List<String> get userTypeOptions => [
    'Internal',
    'External',
    'Contractor',
    'Admin',
  ];

  // Helper getter for role options
  static List<String> get roleOptions => [
    'warehouseManager',
    'supplier',
    'deliveryAgent',
  ];

  // Helper getter for role options with display text
  static List<Map<String, String>> get roleOptionsWithDisplay {
    return [
      {'value': 'warehouseManager', 'label': 'Warehouse Manager'},
      {'value': 'supplier', 'label': 'Supplier'},
      {'value': 'deliveryAgent', 'label': 'Delivery Agent'},
    ];
  }

  @override
  String toString() {
    return 'UserAssignmentModel(userName: $userName, userType: $userType, role: $role)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is UserAssignmentModel &&
        other.userName == userName &&
        other.phoneNumber == phoneNumber &&
        other.userType == userType &&
        other.role == role;
  }

  @override
  int get hashCode {
    return userName.hashCode ^ phoneNumber.hashCode ^ userType.hashCode ^ role.hashCode;
  }
}