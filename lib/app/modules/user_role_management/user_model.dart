import 'package:cloud_firestore/cloud_firestore.dart';

class User {
  final String userId;
  final String name;
  final String email;
  final String role;
  final String phoneNumber;
  final String warehouseId;
  final DocumentReference? userRef; // Firebase document reference

  User({
    required this.userId,
    required this.name,
    required this.email,
    required this.role,
    required this.phoneNumber,
    required this.warehouseId,
    this.userRef,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      userId: json['userId'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      role: json['role'] as String,
      phoneNumber: json['phoneNumber'] as String,
      warehouseId: json['warehouseId'] as String,
      userRef: json['userRef'] is DocumentReference
          ? json['userRef'] as DocumentReference
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'name': name,
      'email': email,
      'role': role,
      'phoneNumber': phoneNumber,
      'warehouseId': warehouseId,
      'userRef': userRef,
    };
  }

  User copyWith({
    String? userId,
    String? name,
    String? email,
    String? role,
    String? phoneNumber,
    String? warehouseId,
    DocumentReference? userRef,
  }) {
    return User(
      userId: userId ?? this.userId,
      name: name ?? this.name,
      email: email ?? this.email,
      role: role ?? this.role,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      warehouseId: warehouseId ?? this.warehouseId,
      userRef: userRef ?? this.userRef,
    );
  }
}