import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../services/apiServices/user_api_service.dart';
import '../user_model.dart';

class UserRoleManagementController extends GetxController {
  final UserApiService userApiService;

  UserRoleManagementController({required this.userApiService});

  var users = <User>[].obs;
  var isLoading = true.obs;
  var errorMessage = ''.obs;
  var searchQuery = ''.obs;
  String warehouseId = 'a2c6de5f-e669-4c9d-a529-e7f749ac0d1d';

  final List<String> availableRoles = [
    'warehouseManager',
    'deliveryAgent',
    'supplier',
  ];

  List<User> get filteredUsers {
    if (searchQuery.isEmpty) return users;
    return users.where((user) {
      final query = searchQuery.toLowerCase();
      return user.name.toLowerCase().contains(query) ||
          user.email.toLowerCase().contains(query) ||
          user.role.toLowerCase().contains(query) ||
          (user.phoneNumber.toLowerCase().contains(query));
    }).toList();
  }

  @override
  void onInit() {
    super.onInit();
    fetchUsers();
    ever(searchQuery, (_) => users.refresh());
  }

  Future<void> fetchUsers() async {
    try {
      isLoading(true);
      errorMessage('');
      final fetchedUsers = await userApiService.getUsers(warehouseId);
      users.assignAll(fetchedUsers);
    } catch (e) {
      errorMessage('Failed to load users: ${e.toString()}');
      Get.snackbar(
          'Error',
          'Failed to load users',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withValues(alpha: 13),
          colorText: Colors.white
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> addUser(User user) async {
    try {
      isLoading(true);
      final newUser = await userApiService.addUser(user,warehouseId);
      users.add(newUser);
      Get.snackbar(
          'Success',
          'User ${user.name} added successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withValues(alpha: 13),
          colorText: Colors.white
      );
    } catch (e) {
      Get.snackbar(
          'Error',
          'Failed to add user: ${e.toString()}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withValues(alpha: 13),
          colorText: Colors.white
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> updateUser(User updatedUser) async {
    try {
      isLoading(true);
      await userApiService.updateUser(updatedUser.userId, updatedUser);
      final index = users.indexWhere((u) => u.userId == updatedUser.userId);
      if (index != -1) users[index] = updatedUser;
      Get.snackbar(
          'Success',
          'User ${updatedUser.name} updated successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withValues(alpha: 13),
          colorText: Colors.white
      );
    } catch (e) {
      Get.snackbar(
          'Error',
          'Failed to update user: ${e.toString()}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withValues(alpha: 13),
          colorText: Colors.white
      );
    } finally {
      isLoading(false);
    }
  }

  Future<void> deleteUser(String userId) async {
    try {
      isLoading(true);
      await userApiService.deleteUser(userId);
      users.removeWhere((user) => user.userId == userId);
      Get.snackbar(
          'Success',
          'User deleted successfully!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green.withValues(alpha: 13),
          colorText: Colors.white
      );
    } catch (e) {
      Get.snackbar(
          'Error',
          'Failed to delete user: ${e.toString()}',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red.withValues(alpha: 13),
          colorText: Colors.white
      );
    } finally {
      isLoading(false);
    }
  }

  void showAddEditUserDialog({User? user}) {
    final nameController = TextEditingController(text: user?.name ?? '');
    final emailController = TextEditingController(text: user?.email ?? '');
    final phoneController = TextEditingController(text: user?.phoneNumber ?? '');
    final selectedRole = (user?.role ?? availableRoles.first).obs;

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: Text(user == null ? 'Add New User' : 'Edit User'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
            TextField(
            controller: nameController,
            decoration: InputDecoration(
              labelText: 'User Name',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
          ),
          const SizedBox(height: 16),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              labelText: 'Email',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            keyboardType: TextInputType.emailAddress,
          ),
          const SizedBox(height: 16),
          TextField(
            controller: phoneController,
            decoration: InputDecoration(
              labelText: 'Phone Number',
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
            ),
            keyboardType: TextInputType.phone,
          ),
          const SizedBox(height: 16),
          Obx(() => DropdownButtonFormField<String>(
              value: selectedRole.value,
              decoration: InputDecoration(
                labelText: 'Role',
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(8),
                ),
              ),
            items: availableRoles.map((role) => DropdownMenuItem(
              value: role,
              child: Text(role),
            )).toList(),
            onChanged: (value) => selectedRole.value = value!,
          ),
          )],
          ),
        ),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (nameController.text.isEmpty || emailController.text.isEmpty) {
                Get.snackbar(
                    'Error',
                    'Name and Email are required',
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.red.withValues(alpha: 13),
                    colorText: Colors.white
                );
                return;
              }

              final userData = User(
                userId: user?.userId ?? DateTime.now().millisecondsSinceEpoch.toString(),
                name: nameController.text,
                email: emailController.text,
                phoneNumber: phoneController.text,
                role: selectedRole.value,
                warehouseId: user?.warehouseId ?? 'default-warehouse',
              );

              if (user == null) {
                addUser(userData);
              } else {
                updateUser(userData);
              }
              Get.back();
            },
            child: Text(user == null ? 'Add User' : 'Update User'),
          ),
        ],
      ),
    );
  }

  void showDeleteConfirmationDialog(User user) {
    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        title: const Text('Confirm Deletion'),
        content: Text('Delete user ${user.name}? This action cannot be undone.'),
        actions: [
          TextButton(
            onPressed: Get.back,
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
            ),
            onPressed: () {
              deleteUser(user.userId);
              Get.back();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}