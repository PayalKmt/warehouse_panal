import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/app_bar_section.dart';
import 'package:warehouse_panel/app/modules/app_drawer.dart';
import '../controllers/user_role_management_controller.dart';

class UserRoleManagementView extends GetView<UserRoleManagementController> {
  const UserRoleManagementView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: const AppBarSection(),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'User Role Management',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        ElevatedButton.icon(
                          onPressed: () => controller.showAddEditUserDialog(),
                          icon: const Icon(Icons.add),
                          label: const Text('Add New User'),
                          style: ElevatedButton.styleFrom(
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(8)),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: TextField(
                        onChanged: (value) =>
                        controller.searchQuery.value = value,
                        decoration: InputDecoration(
                          labelText: 'Search Users',
                          hintText: 'Search by name, email, role or phone number',
                          prefixIcon: const Icon(Icons.search),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          contentPadding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 16),
                        ),
                      ),
                    ),
                    Obx(() {
                      if (controller.isLoading.value) {
                        return const Center(child: CircularProgressIndicator());
                      } else if (controller.errorMessage.isNotEmpty) {
                        return Center(
                            child: Text(
                              'Error: ${controller.errorMessage.value}',
                              style: const TextStyle(color: Colors.red),
                            ));
                      } else if (controller.users.isEmpty) {
                        return const Center(child: Text('No users found.'));
                      } else {
                        return SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: SizedBox(
                            width: 1100, // Adjusted width for columns
                            child: DataTable(
                              columnSpacing: 24,
                              dataRowMaxHeight: 60,
                              dataRowMinHeight: 50,
                              headingRowColor:
                              WidgetStateProperty.all(Colors.grey[100]),
                              decoration: BoxDecoration(
                                border: Border.all(color: Colors.grey.shade300),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              columns: const [
                                DataColumn(
                                    label: Text('Name',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Email',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Phone Number',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Role',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                                DataColumn(
                                    label: Text('Actions',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold))),
                              ],
                              rows: controller.users.map((user) {
                                return DataRow(
                                  cells: [
                                    DataCell(Text(user.name)),
                                    DataCell(Text(user.email)),
                                    DataCell(Text(user.phoneNumber)),
                                    DataCell(
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: _getRoleColor(user.role),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          user.role,
                                          style: const TextStyle(
                                              color: Colors.white, fontSize: 12),
                                        ),
                                      ),
                                    ),
                                    DataCell(Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.edit,
                                              color: Colors.blue),
                                          onPressed: () => controller
                                              .showAddEditUserDialog(user: user),
                                          tooltip: 'Edit User',
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.delete,
                                              color: Colors.red),
                                          onPressed: () => controller
                                              .showDeleteConfirmationDialog(user),
                                          tooltip: 'Delete User',
                                        ),
                                      ],
                                    )),
                                  ],
                                );
                              }).toList(),
                            ),
                          ),
                        );
                      }
                    }),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Color _getRoleColor(String role) {
    switch (role) {
      case 'Admin':
        return Colors.deepPurple;
      case 'Warehouse Manager':
        return Colors.teal;
      case 'Staff':
        return Colors.orange;
      case 'Viewer':
        return Colors.grey;
      default:
        return Colors.blueGrey;
    }
  }
}