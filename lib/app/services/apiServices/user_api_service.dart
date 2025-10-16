import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../modules/user_role_management/user_model.dart';
import '../config/api_config.dart';

class UserApiService {
  final http.Client client;

  UserApiService({required this.client});

  Future<List<User>> getUsers(String warehouseId) async {
    try {
      String url = '${ApiConfig.getWarehouseUsers}/$warehouseId';
      final response = await client.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );
      // print(response.body);

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        // return List<User>.from(data['users'].map((user) => User.fromJson(user)));
        return List<User>.from(data.map((user) => User.fromJson(user)));
      }
      throw Exception('Failed to load users: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to load users: $e');
    }
  }

  Future<User> addUser(User user, String warehouseId) async {
    try {
      final response = await client.post(
        Uri.parse(ApiConfig.createWarehouseUser),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({...user.toJson(), 'warehouseId': warehouseId}),
      );

      if (response.statusCode == 201) {
        return User.fromJson(json.decode(response.body));
      }
      throw Exception('Failed to add user: ${response.statusCode}');
    } catch (e) {
      throw Exception('Failed to add user: $e');
    }
  }

  Future<void> updateUser(String userId, User user) async {
    try {
      final response = await client.put(
        Uri.parse('${ApiConfig.updateWarehouseUser}/$userId'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(user.toJson()),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to update user: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update user: $e');
    }
  }

  Future<void> deleteUser(String userId) async {
    try {
      final response = await client.delete(
        Uri.parse('${ApiConfig.deleteWarehouseUser}/$userId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete user: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete user: $e');
    }
  }
}