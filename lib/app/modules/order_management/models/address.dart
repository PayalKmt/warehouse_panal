import 'coordinates.dart';

class Address {
  String street;
  String city;
  String state;
  String postalCode;
  String country;
  Coordinates? coordinates; // Optional coordinates

  Address({
    required this.street,
    required this.city,
    required this.state,
    required this.postalCode,
    required this.country,
    this.coordinates,
  });

  factory Address.fromJson(Map<String, dynamic> json) {
    return Address(
      street: json['street'] as String,
      city: json['city'] as String,
      state: json['state'] as String,
      postalCode: json['postalCode'] as String,
      country: json['country'] as String,
      coordinates: json['coordinates'] != null
          ? Coordinates.fromJson(json['coordinates'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'street': street,
      'city': city,
      'state': state,
      'postalCode': postalCode,
      'country': country,
      'coordinates': coordinates?.toJson(),
    };
  }

  @override
  String toString() {
    return '$street, $city, $state, $postalCode, $country';
  }
}