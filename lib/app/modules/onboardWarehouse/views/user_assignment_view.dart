import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../controllers/user_assignment_controller.dart';

class UserAssignmentView extends GetView<UserAssignmentController> {
  const UserAssignmentView({super.key});

  static const Color inputFillColor = Color(0xFFFFFFFF);
  static const Color primaryColor = Color(0xFFFF8307); // 🔥 orange accent
  static const Color textColor = Color(0xFF333333);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'User Assignment',
            style: TextStyle(
              fontSize: 35.sp,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          SizedBox(height: 20.h),
          Form(
            key: controller.formKey,
            child: Column(
              children: [
                _buildTextField(
                  controller: controller.userNameController,
                  labelText: 'User Name',
                  validator: (value) => value!.isEmpty ? 'Required' : null,
                ),
                _buildTextField(
                  controller: controller.phoneNumberController,
                  labelText: 'Phone Number',
                  keyboardType: TextInputType.phone,
                  validator: (value) => value!.isEmpty ? 'Required' : null,
                ),
                Obx(
                      () => _buildDropdownField(
                    value: controller.selectedUserType.value.isEmpty
                        ? null
                        : controller.selectedUserType.value,
                    items: ['Warehouse Manager', 'Supplier', 'Delivery Agent'],
                    labelText: 'User Type',
                    onChanged: (value) {
                      controller.selectedUserType.value = value!;
                    },
                    validator: (value) =>
                    value == null || value.isEmpty ? 'Required' : null,
                  ),
                ),
                SizedBox(height: 22.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: ElevatedButton.icon(
                    onPressed: controller.addUserAssignment,
                    icon: Icon(Icons.add, color: Colors.white,size: 25.sp,),
                    label: Text(
                      'Add User',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        fontSize: 22.sp
                      ),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      padding: EdgeInsets.symmetric(
                        horizontal: 22.w,
                        vertical: 18.h,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8.r),
                      ),
                      elevation: 2,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 40.h),
          Text(
            'Assigned Users:',
            style: TextStyle(
              fontSize: 35.sp,
              fontWeight: FontWeight.bold,
              color: textColor,
            ),
          ),
          SizedBox(height: 20.h),
          Obx(() {
            if (controller.userAssignments.isEmpty) {
              return Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                  child: Text(
                    'No users assigned yet.',
                    style: TextStyle(color: Colors.black54),
                  ),
                ),
              );
            }
            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: controller.userAssignments.length,
              itemBuilder: (context, index) {
                final user = controller.userAssignments[index];
                return Card(
                  margin: EdgeInsets.symmetric(vertical: 10.h),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.r),
                  ),
                  child: ListTile(
                    title: Text(
                      user.userName.toUpperCase(),
                      style: TextStyle(fontWeight: FontWeight.bold,fontSize: 28.sp),
                    ),
                    subtitle: Text('${user.phoneNumber} - ${user.userType}',style: TextStyle(fontSize: 25.sp),),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red,size: 30.sp,),
                      onPressed: () => controller.removeUserAssignment(index),
                    ),
                  ),
                );
              },
            );
          }),
          SizedBox(height: 20.h),
          // Action Buttons
          _buildActionButtons(),

          SizedBox(height: 40.h),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        SizedBox(width: 20.w),
        SizedBox(
          width: Get.width * 0.2,
          child: ElevatedButton(
            onPressed: () {
              if (controller.validateAndSave()) {
                Get.snackbar(
                  'Success',
                  'Warehouse details saved successfully!',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              } else {

                  Get.snackbar(
                    'Validation Error',
                    'Please add users',
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 5),
                  );
                }

            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              minimumSize: Size(double.infinity, 70.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              elevation: 0,
            ),
            child: Text(
              'Save Details',
              style: TextStyle(
                fontSize: 25.sp,
                color: Colors.white,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // --- Styled TextField ---
  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        style: TextStyle(color: textColor,fontSize: 22.sp),
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(color: Colors.black87,fontSize: 22.sp),
          hintText: 'Enter ${labelText.toLowerCase()}',
          hintStyle: TextStyle(
            color: Color(0xFF999999), // hint color halka grey
            fontWeight: FontWeight.w400, // thin se thoda readable
            fontSize: 22.sp, // thoda bada aur readable
          ),
          filled: true,
          fillColor: inputFillColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.black26),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.black26),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: primaryColor, width: 1.5),
          ),
          contentPadding:
          EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        ),
        validator: validator,
      ),
    );
  }

  // --- Styled Dropdown ---
  Widget _buildDropdownField({
    required String? value,
    required List<String> items,
    required String labelText,
    required ValueChanged<String?> onChanged,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: labelText,
          labelStyle: TextStyle(color: Colors.black87,fontSize: 22.sp),
          filled: true,
          fillColor: inputFillColor,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.black26),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: Colors.black26),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(8.r),
            borderSide: const BorderSide(color: primaryColor, width: 1.5),
          ),
          contentPadding:
          EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        ),
        items: items
            .map(
              (item) => DropdownMenuItem(
            value: item,
            child: Text(item),
          ),
        )
            .toList(),
        onChanged: onChanged,
        validator: validator,
      ),
    );
  }
}
