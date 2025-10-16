import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:flutter/material.dart';

import '../controllers/warehouse_details_controller.dart';

class WarehouseDetailsView extends GetView<WarehouseDetailsController> {
  const WarehouseDetailsView({super.key});

  static const Color inputFillColor = Color(0xFFFFFFFF);
  static const Color primaryColor = Color(0xFFF6E5C4);
  static const Color textColor = Color(0xFF333333);

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1),
      child: Container(
        margin: EdgeInsets.only(top: Get.height * 0.05),
        padding: EdgeInsets.symmetric(
          horizontal: Get.width * 0.02,
          vertical: 25.h,
        ),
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
              Text(
                'Warehouse Information',
                style: TextStyle(
                  fontSize: 35.sp,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              SizedBox(height: 20.h),

              // --- Basic Info Section ---
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.warehouseNameController,
                  labelText: 'Warehouse Name',
                  validator: controller.validateWarehouseName,
                ),
                _buildTextField(
                  controller: controller.warehouseCodeController,
                  labelText: 'Warehouse Code',
                  validator: controller.validateWarehouseCode,
                ),
              ),

              // Full-width Address
              _buildTextField(
                controller: controller.addressController,
                labelText: 'Address',
                validator: controller.validateAddress,
              ),

              // City and Capacity
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.cityController,
                  labelText: 'City',
                  validator: controller.validateCity,
                ),
                _buildTextField(
                  controller: controller.capacityController,
                  labelText: 'Capacity (SQFT)',
                  keyboardType: TextInputType.number,
                  validator: controller.validateCapacity,
                ),
              ),

              // State and Warehouse Type
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.stateController,
                  labelText: 'State',
                  validator: controller.validateState,
                ),
                Obx(
                  () => _buildDropdownField(
                    value:
                        controller.selectedWarehouseType.value.isEmpty
                            ? null
                            : controller.selectedWarehouseType.value,
                    items: [
                      'Cold Storage',
                      'Dry Storage',
                      'Bonded Warehouse',
                      'Distribution Center',
                      'General Warehouse',
                    ],
                    labelText: 'Warehouse Type',
                    onChanged: (value) {
                      controller.selectedWarehouseType.value = value!;
                    },
                    validator: controller.validateWarehouseType,
                  ),
                ),
              ),

              // Pin Code and Operational Hours
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.pinCodeController,
                  labelText: 'Pin Code',
                  keyboardType: TextInputType.number,
                  validator: controller.validatePinCode,
                ),
                _buildTextField(
                  controller: controller.operationalHoursController,
                  labelText: 'Operational Hours',
                  validator: controller.validateOperationalHours,
                ),
              ),

              // Country and Product Categories
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.countryController,
                  labelText: 'Country',
                  validator: controller.validateCountry,
                ),
                _buildTextField(
                  controller: controller.productCategoriesController,
                  labelText: 'Product Categories (Optional)',
                ),
              ),

              // Upload Button for Product List
              Obx(
                () => _buildFileUploadSection(
                  label: 'Product List',
                  fileName:
                      controller.warehouseDetails.value.productListFilePath,
                  onUpload:
                      () => _showFileUploadDialog(
                        context,
                        'Product List',
                        controller.uploadProductList,
                      ),
                  onClear: controller.clearProductListFile,
                  hasFile: controller.hasProductListFile,
                ),
              ),

              SizedBox(height: 35.h),

              // --- Contact and Legal Section ---
              Text(
                'Contact & Legal Details',
                style: TextStyle(
                  fontSize: 35.sp,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                ),
              ),
              SizedBox(height: 20.h),

              // Contact Numbers
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.contactNumberDisplayController,
                  labelText: 'Contact Number (Display)',
                  keyboardType: TextInputType.phone,
                  validator: controller.validateContactNumberDisplay,
                ),
                _buildTextField(
                  controller: controller.contactNumberVerifiedController,
                  labelText: 'Contact Number (Verified)',
                  keyboardType: TextInputType.phone,
                  validator: controller.validateContactNumberVerified,
                ),
              ),

              // GST Number and Upload Button
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.gstNumberController,
                  labelText: 'GST Number (Optional)',
                  validator: controller.validateGSTNumber,
                ),
                Obx(
                  () => _buildFileUploadSection(
                    label: 'Company GST Certificate',
                    fileName:
                        controller.warehouseDetails.value.companyGSTFilePath,
                    onUpload:
                        () => _showFileUploadDialog(
                          context,
                          'GST Certificate',
                          controller.uploadCompanyGST,
                        ),
                    onClear: controller.clearCompanyGSTFile,
                    hasFile: controller.hasCompanyGSTFile,
                    compact: true,
                  ),
                ),
              ),

              // PAN Number and Upload Button
              _buildDoubleRow(
                _buildTextField(
                  controller: controller.panNumberController,
                  labelText: 'PAN Number (Optional)',
                  validator: controller.validatePANNumber,
                ),
                Obx(
                  () => _buildFileUploadSection(
                    label: 'Company PAN Card',
                    fileName:
                        controller.warehouseDetails.value.companyPANFilePath,
                    onUpload:
                        () => _showFileUploadDialog(
                          context,
                          'PAN Card',
                          controller.uploadCompanyPAN,
                        ),
                    onClear: controller.clearCompanyPANFile,
                    hasFile: controller.hasCompanyPANFile,
                    compact: true,
                  ),
                ),
              ),

              // Logo Upload
              Obx(
                () => _buildFileUploadSection(
                  label: 'Company Logo',
                  fileName: controller.warehouseDetails.value.logoFilePath,
                  onUpload:
                      () => _showFileUploadDialog(
                        context,
                        'Logo',
                        controller.uploadLogo,
                      ),
                  onClear: controller.clearLogoFile,
                  hasFile: controller.hasLogoFile,
                ),
              ),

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

  Widget _buildFileUploadSection({
    required String label,
    required String? fileName,
    required VoidCallback onUpload,
    required VoidCallback onClear,
    required bool hasFile,
    bool compact = false,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 20.sp,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
          SizedBox(height: 10.h),
          if (hasFile)
            _buildFileCard(fileName!, onClear, compact)
          else
            _buildUploadButton(
              text: 'Upload $label',
              onPressed: onUpload,
              compact: compact,
            ),
        ],
      ),
    );
  }

  Widget _buildFileCard(String fileName, VoidCallback onClear, bool compact) {
    return Container(
      width: compact ? null : double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        color: Colors.green[50],
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: Colors.green),
      ),
      child: Row(
        mainAxisAlignment:
            compact ? MainAxisAlignment.start : MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Icon(Icons.check_circle, color: Colors.green, size: 22.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Text(
                    fileName.split('/').last,
                    style: TextStyle(fontSize: 22.sp),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            icon: Icon(Icons.close, size: 22.sp),
            onPressed: onClear,
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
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
                // Show validation errors
                final errors = controller.validationErrors;
                if (errors.isNotEmpty) {
                  Get.snackbar(
                    'Validation Error',
                    errors.join('\n'),
                    backgroundColor: Colors.red,
                    colorText: Colors.white,
                    duration: const Duration(seconds: 5),
                  );
                }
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

  void _showFileUploadDialog(
    BuildContext context,
    String fileType,
    Function(String) uploadFunction,
  ) {
    // Simulate file path selection - in real app, use file_picker
    final simulatedPath =
        '/documents/$fileType/${DateTime.now().millisecondsSinceEpoch}.pdf';

    showDialog(
      context: context,
      builder:
          (context) => AlertDialog(
            title: Text('Upload $fileType'),
            content: Text(
              'Simulating $fileType upload. In real app, this would open file picker.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Cancel'),
              ),
              ElevatedButton(
                onPressed: () {
                  uploadFunction(simulatedPath);
                  Navigator.pop(context);
                },
                child: const Text('Simulate Upload'),
              ),
            ],
          ),
    );
  }

  // --- Helper Widgets ---
  Widget _buildDoubleRow(Widget widget1, Widget widget2) {
    return Row(
      children: [
        Expanded(child: widget1),
        SizedBox(width: 16.w),
        Expanded(child: widget2),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
          SizedBox(height: 10.h),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: 'Enter ${labelText.toLowerCase()}',
              hintStyle: TextStyle(
                color: Color(0xFF999999), // hint color halka grey
                fontWeight: FontWeight.w400, // thin se thoda readable
                fontSize: 22.sp, // thoda bada aur readable
              ),
              filled: true,
              fillColor: inputFillColor,
              // focusColor: Colors.white,

              // Default (enabled) border
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.grey, width: 1), // color & width
              ),

              // On Focus
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8.r),
                borderSide: const BorderSide(color: Colors.orange, width: 1.5),
              ),

              // On Error
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.red, width: 1.2),
              ),

              // On Hover (MaterialStateProperty ke sath)
              // Works when inside Material widget (like MouseRegion on web/desktop)
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.grey, width: 1),
              ),

              contentPadding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 18.h,
              ),
            ),
            validator: validator,
          )
        ],
      ),
    );
  }

  Widget _buildDropdownField({
    required String? value,
    required List<String> items,
    required String labelText,
    required ValueChanged<String?> onChanged,
    String? Function(String?)? validator,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 10.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            labelText,
            style: TextStyle(
              fontSize: 22.sp,
              fontWeight: FontWeight.w500,
              color: textColor,
            ),
          ),
          SizedBox(height: 10.h),
          DropdownButtonFormField<String>(
            value: value,
            decoration: InputDecoration(
              hintText: 'Select',
              hintStyle: TextStyle(
                color: Color(0xFF999999), // hint color halka grey
                fontWeight: FontWeight.w400, // thin se thoda readable
                fontSize: 15.sp, // thoda bada aur readable
              ),
              filled: true,
              fillColor: inputFillColor,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: primaryColor, width: 1),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6.r),
                borderSide: const BorderSide(color: Colors.grey, width: 1), // color & width
              ),
              contentPadding: EdgeInsets.symmetric(
                horizontal: 20.w,
                vertical: 18.h,
              ),
            ),
            items:
                items
                    .map(
                      (item) =>
                          DropdownMenuItem(value: item, child: Text(item)),
                    )
                    .toList(),
            onChanged: onChanged,
            validator: validator,
          ),
        ],
      ),
    );
  }

  Widget _buildUploadButton({
    required String text,
    required VoidCallback onPressed,
    bool compact = false,
  }) {
    return SizedBox(
      width: compact ? null : Get.width * 0.37,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(
          Icons.cloud_upload_outlined,
          color: Colors.black,
          size: 25.sp,
        ),
        label: Text(
          text,
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
            fontSize: 22.sp,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.white,
          minimumSize: Size(compact ? 0 : double.infinity, 80.h),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(0),side: const BorderSide(
            color: Colors.black, // border color
            width: 1.5,           // border width
          ),),
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 18.h),
        ),
      ),
    );
  }
}
