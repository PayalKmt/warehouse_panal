import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../controllers/subscription_plan_controller.dart';

class SubscriptionPlanView extends GetView<SubscriptionPlanController> {
  const SubscriptionPlanView({super.key});

  static const Color inputFillColor = Color(0xFFFFFFFF);
  static const Color textColor = Color(0xFF333333);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1),
      child: Container(
        margin: EdgeInsets.only(top: Get.height * 0.05),
        padding: EdgeInsets.symmetric(horizontal: Get.width * 0.02, vertical: 25.h),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.grey.withValues(alpha: 1),
              blurStyle: BlurStyle.outer,
              blurRadius: 4.r,
            ),
          ],
          borderRadius: BorderRadius.circular(8.r),
        ),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                'Subscription Plan',
                style: TextStyle(fontSize: 35.sp, fontWeight: FontWeight.bold, color: textColor),
              ),
              SizedBox(height: 20.h),

              // Section: Plan Info
              Text(
                'Plan Information',
                style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, color: textColor),
              ),
              SizedBox(height: 20.h),

              // Plan Name Dropdown
              Obx(() => _buildDropdownField(
                value: controller.selectedPlanName.value,
                items: controller.predefinedPlans.map((p) => p.planName).toList(),
                labelText: 'Plan Name',
                onChanged: controller.onPlanSelected,
                validator: controller.validatePlanName,
              )),

              // Price & Billing Cycle (read-only)
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.priceController,
                  labelText: 'Price',
                  readOnly: true,
                ),
                Obx(() => _buildDropdownField(
                  value: controller.selectedBillingCycle.value,
                  items: controller.billingCycleOptions,
                  labelText: 'Billing Cycle',
                  onChanged: null, // fixed for predefined plan
                )),
              ),

              // Users & Orders (read-only)
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.maxUsersController,
                  labelText: 'Max Users',
                  readOnly: true,
                ),
                _buildTextField(
                  controller: controller.maxOrdersController,
                  labelText: 'Max Orders',
                  readOnly: true,
                ),
              ),

              // Dates
              _buildDoubleRow(
                _buildDateField(
                  context: context,
                  controller: controller.startDateController,
                  labelText: 'Start Date (Optional)',
                  onTap: () => controller.pickDate(context, true),
                ),
                _buildDateField(
                  context: context,
                  controller: controller.endDateController,
                  labelText: 'End Date (Optional)',
                  onTap: () => controller.pickDate(context, false),
                ),
              ),

              // Promocode
              _buildTextField(
                controller: controller.promocodeController,
                labelText: 'Promocode (Optional)',
              ),

              // Status & Auto Renew
              _buildDoubleRow(
                Obx(() => _buildDropdownField(
                  value: controller.selectedStatus.value,
                  items: controller.statusOptions,
                  labelText: 'Status',
                  onChanged: (value) {
                    controller.selectedStatus.value = value!;
                  },
                )),
                Obx(() => _buildToggleField(
                  labelText: 'Auto Renew',
                  value: controller.autoRenew.value,
                  onChanged: (value) {
                    controller.autoRenew.value = value;
                  },
                )),
              ),

              SizedBox(height: 20.h),

              // Section: Features (read-only for predefined plan)
              Text(
                'Features',
                style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, color: textColor),
              ),
              SizedBox(height: 15.h),
              Obx(() => controller.featuresList.isEmpty
                  ? Padding(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                child: Text('No features available', style: TextStyle(color: Colors.black)),
              )
                  : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: controller.featuresList
                        .map((feature) => Chip(
                      label: Text(feature, style: TextStyle(color: Colors.white,fontSize: 22.sp),),
                      backgroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        side: const BorderSide(
                          color: Colors.black, // border color
                          width: 1,            // border width
                        ),
                        // borderRadius: BorderRadius.circular(8), // rounded corners
                      ),
                    ))
                        .toList(),
                  ),
                  SizedBox(height: 30.h),
                ],
              )),

              // Section: Allowed Roles (read-only for predefined plan)
              Text(
                'Allowed User Roles',
                style: TextStyle(fontSize: 32.sp, fontWeight: FontWeight.bold, color: textColor),
              ),
              SizedBox(height: 15.h),
              Obx(() => Wrap(
                spacing: 8,
                runSpacing: 8,
                children: controller.selectedUserRoles
                    .map((role) => FilterChip(
                  label: Text(role),
                  selected: true,
                  onSelected: null, // read-only
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(
                      color: Colors.black, // border color
                      width: 1,            // border width
                    ),
                    // borderRadius: BorderRadius.circular(8), // rounded corners
                  ),
                  selectedColor: Color(0xFFEFC582),
                  checkmarkColor: Colors.black,
                  labelStyle: TextStyle(color: Colors.black,fontSize: 22.sp),
                ))
                    .toList(),
              )),
              SizedBox(height: 40.h),

              // Action Buttons
              _buildActionButtons(),
              SizedBox(height: 40.h),
            ],
          ),
        ),
      ),
    );
  }

  // --- Helper Widgets ---
  Widget _buildDoubleRow(Widget widget1, Widget widget2) {
    return Row(
      children: [
        Expanded(child: widget1),
        SizedBox(width: 20.w),
        Expanded(child: widget2),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(labelText,
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500, color: textColor)),
          SizedBox(height: 10.h),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            readOnly: readOnly,
            decoration: InputDecoration(
              hintText: 'Enter ${labelText.toLowerCase()}',
              hintStyle: TextStyle(fontSize: 22.sp),
              filled: true,
              fillColor: inputFillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Colors.orange, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.grey, width: 1),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
            ),
            validator: validator,
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required List<String> items,
    required String labelText,
    required ValueChanged<String?>? onChanged,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(labelText,
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500, color: textColor)),
          SizedBox(height: 10.h),
          DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              filled: true,
              fillColor: inputFillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Colors.orange, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.grey, width: 1),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
            ),
            items: items.map((item) => DropdownMenuItem(value: item, child: Text(item))).toList(),
            onChanged: onChanged,
            validator: validator,
          ),
        ],
      ),
    );
  }

  Widget _buildToggleField({
    required String labelText,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(labelText,
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500, color: textColor)),
          SizedBox(height: 10.h),
          Container(
            height: 56,
            decoration: BoxDecoration(
              color: inputFillColor,
              borderRadius: BorderRadius.circular(8.r),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 20.w),
                  child: Text(value ? 'Enabled' : 'Disabled',style: TextStyle(fontSize: 25.sp),),
                ),
                Switch(
                  value: value,
                  onChanged: onChanged,
                  activeColor: Colors.orange,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateField({
    required BuildContext context,
    required TextEditingController controller,
    required String labelText,
    required VoidCallback onTap,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(labelText,
              style: TextStyle(fontSize: 22.sp, fontWeight: FontWeight.w500, color: textColor)),
          SizedBox(height: 10.h),
          TextFormField(
            controller: controller,
            readOnly: true,
            decoration: InputDecoration(
              hintText: 'Select ${labelText.toLowerCase()}',
              hintStyle: TextStyle(fontSize: 22.sp),
              filled: true,
              fillColor: inputFillColor,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8.r), borderSide: BorderSide.none),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Colors.orange, width: 1.5),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.grey, width: 1),
              ),
              contentPadding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
              suffixIcon: Icon(Icons.calendar_today,size: 25.sp,),
            ),
            onTap: onTap,
            validator: validator,
          ),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          width: Get.width * 0.2,
          child: OutlinedButton(
            onPressed: controller.resetForm,
            style: OutlinedButton.styleFrom(
              backgroundColor: Colors.black,
              minimumSize: Size(double.infinity, 80.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4.r),
              ),
              side: BorderSide(color: Colors.black),
            ),
            child: Text(
              'Reset',
              style: TextStyle(
                color: Colors.white,
                fontSize: 25.sp,
                fontWeight: FontWeight.w300,
              ),
            ),
          ),
        ),
        SizedBox(
          width: Get.width * 0.2,
          child: ElevatedButton(
            onPressed: () {
              if (controller.validateAndSave()) {
                Get.snackbar(
                  'Success',
                  'Subscription plan saved successfully!',
                  backgroundColor: Colors.green,
                  colorText: Colors.white,
                );
              } else {
                Get.snackbar(
                  'Validation Error',
                  'Please fill in all required fields correctly.',
                  backgroundColor: Colors.red,
                  colorText: Colors.white,
                  duration: const Duration(seconds: 5),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.orange,
              minimumSize: Size(double.infinity, 80.h),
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
}
