import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../models/userAssignmentModel.dart';

class UserAssignmentController extends GetxController {
  final formKey = GlobalKey<FormState>();

  var userAssignments = <UserAssignmentModel>[].obs;
  var selectedRole = Rx<String>('warehouseManager'); // Default role

  final TextEditingController userNameController = TextEditingController();
  final TextEditingController phoneNumberController = TextEditingController();
  var selectedUserType = ''.obs;

  // Available options
  final List<String> userTypeOptions = UserAssignmentModel.userTypeOptions;
  final List<String> roleOptions = UserAssignmentModel.roleOptions;
  final List<Map<String, String>> roleOptionsWithDisplay = UserAssignmentModel.roleOptionsWithDisplay;

  @override
  void onInit() {
    super.onInit();
    // Initialize with default role
    selectedRole.value = 'warehouseManager';
  }

  @override
  void onClose() {
    userNameController.dispose();
    phoneNumberController.dispose();
    super.onClose();
  }

  void addUserAssignment() {
    if (formKey.currentState?.validate() ?? false) {
      formKey.currentState?.save();

      final newAssignment = UserAssignmentModel(
        userName: userNameController.text.trim(),
        phoneNumber: phoneNumberController.text.trim(),
        userType: selectedUserType.value,
        role: selectedRole.value,
      );

      // Validate the model before adding
      if (newAssignment.isValid) {
        userAssignments.add(newAssignment);
        _clearForm();
        Get.snackbar('Success', 'User assigned successfully!');
      } else {
        // Show validation errors from the model
        final errors = newAssignment.validationErrors;
        Get.snackbar(
          'Validation Error',
          errors.join('\n'),
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    }
  }

  void _clearForm() {
    userNameController.clear();
    phoneNumberController.clear();
    selectedUserType.value = '';
    selectedRole.value = 'warehouseManager'; // Reset to default
  }

  void removeUserAssignment(int index) {
    if (index >= 0 && index < userAssignments.length) {
      final removedUser = userAssignments[index];
      userAssignments.removeAt(index);
      Get.snackbar('Removed', '${removedUser.userName} assignment removed.');
    }
  }

  void updateUserAssignment(int index, UserAssignmentModel updatedAssignment) {
    if (index >= 0 && index < userAssignments.length && updatedAssignment.isValid) {
      userAssignments[index] = updatedAssignment;
      Get.snackbar('Updated', 'User assignment updated successfully!');
    }
  }

  void loadUserAssignmentForEditing(int index) {
    if (index >= 0 && index < userAssignments.length) {
      final assignment = userAssignments[index];
      userNameController.text = assignment.userName;
      phoneNumberController.text = assignment.phoneNumber;
      selectedUserType.value = assignment.userType;
      selectedRole.value = assignment.role;
    }
  }

  void clearAllAssignments() {
    userAssignments.clear();
    Get.snackbar('Cleared', 'All user assignments cleared.');
  }

  // Validation methods
  String? validateUserName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'User Name is required.';
    }
    return null;
  }

  String? validatePhoneNumber(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Phone Number is required.';
    }
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'Phone number must be digits.';
    }
    return null;
  }

  String? validateUserType(String? value) {
    if (selectedUserType.value.isEmpty) {
      return 'User Type is required.';
    }
    return null;
  }

  String? validateRole(String? value) {
    if (selectedRole.value.isEmpty) {
      return 'Role is required.';
    }
    if (!roleOptions.contains(selectedRole.value)) {
      return 'Please select a valid role.';
    }
    return null;
  }

  // Check if form is valid for submission
  bool validateAndSave() {
    // If there are no assignments, it's considered valid to proceed (as per 'Skip' button)
    if (userAssignments.isEmpty) {
      return true;
    }

    // Validate all existing assignments
    for (int i = 0; i < userAssignments.length; i++) {
      if (!userAssignments[i].isValid) {
        Get.snackbar(
          'Invalid Assignment',
          'Assignment ${i + 1} has validation errors.',
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
        return false;
      }
    }
    return true;
  }

  // Get all user assignments as JSON
  List<Map<String, dynamic>> getAssignmentsJson() {
    return userAssignments.map((assignment) => assignment.toJson()).toList();
  }

  // Load assignments from JSON
  void loadAssignmentsFromJson(List<dynamic> jsonList) {
    userAssignments.assignAll(
        jsonList.map((json) => UserAssignmentModel.fromJson(json)).toList()
    );
  }

  // Helper methods
  List<UserAssignmentModel> getUsersByRole(String role) {
    return userAssignments.where((user) => user.role == role).toList();
  }

  List<UserAssignmentModel> getUsersByType(String userType) {
    return userAssignments.where((user) => user.userType == userType).toList();
  }

  bool get hasAssignments => userAssignments.isNotEmpty;

  int get totalAssignments => userAssignments.length;

  // Get role counts
  Map<String, int> get roleCounts {
    final counts = <String, int>{};
    for (final role in roleOptions) {
      counts[role] = userAssignments.where((user) => user.role == role).length;
    }
    return counts;
  }

  // Get user type counts
  Map<String, int> get userTypeCounts {
    final counts = <String, int>{};
    for (final assignment in userAssignments) {
      counts[assignment.userType] = (counts[assignment.userType] ?? 0) + 1;
    }
    return counts;
  }
}