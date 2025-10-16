import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../models/warehouseDetailsModel.dart';

class WarehouseDetailsController extends GetxController {
  final formKey = GlobalKey<FormState>();

  var warehouseDetails = WarehouseDetailsModel.empty().obs;

  // Rx variables for form fields
  final TextEditingController warehouseNameController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController warehouseCodeController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController pinCodeController = TextEditingController();
  final TextEditingController operationalHoursController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController productCategoriesController = TextEditingController();
  final TextEditingController contactNumberDisplayController = TextEditingController();
  final TextEditingController contactNumberVerifiedController = TextEditingController();
  final TextEditingController gstNumberController = TextEditingController();
  final TextEditingController panNumberController = TextEditingController();

  var selectedWarehouseType = ''.obs;

  @override
  void onInit() {
    super.onInit();
    _initializeControllers();
  }

  void _initializeControllers() {
    warehouseNameController.text = warehouseDetails.value.warehouseName;
    addressController.text = warehouseDetails.value.address;
    warehouseCodeController.text = warehouseDetails.value.warehouseCode;
    cityController.text = warehouseDetails.value.city;
    capacityController.text = warehouseDetails.value.capacity;
    stateController.text = warehouseDetails.value.state;
    pinCodeController.text = warehouseDetails.value.pinCode;
    operationalHoursController.text = warehouseDetails.value.operationalHours;
    countryController.text = warehouseDetails.value.country;
    productCategoriesController.text = warehouseDetails.value.productCategories ?? '';
    contactNumberDisplayController.text = warehouseDetails.value.contactNumberDisplay;
    contactNumberVerifiedController.text = warehouseDetails.value.contactNumberVerified;
    gstNumberController.text = warehouseDetails.value.gstNumber ?? '';
    panNumberController.text = warehouseDetails.value.panNumber ?? '';
    selectedWarehouseType.value = warehouseDetails.value.warehouseType;
  }

  @override
  void onClose() {
    warehouseNameController.dispose();
    addressController.dispose();
    warehouseCodeController.dispose();
    cityController.dispose();
    capacityController.dispose();
    stateController.dispose();
    pinCodeController.dispose();
    operationalHoursController.dispose();
    countryController.dispose();
    productCategoriesController.dispose();
    contactNumberDisplayController.dispose();
    contactNumberVerifiedController.dispose();
    gstNumberController.dispose();
    panNumberController.dispose();
    super.onClose();
  }

  bool validateAndSave() {
    if (formKey.currentState?.validate() ?? false) {
      formKey.currentState?.save();
      updateWarehouseDetails();
      return true;
    }
    return false;
  }

  void updateWarehouseDetails() {
    warehouseDetails.update((val) {
      if (val != null) {
        val.warehouseName = warehouseNameController.text.trim();
        val.address = addressController.text.trim();
        val.warehouseCode = warehouseCodeController.text.trim();
        val.city = cityController.text.trim();
        val.capacity = capacityController.text.trim();
        val.state = stateController.text.trim();
        val.warehouseType = selectedWarehouseType.value;
        val.pinCode = pinCodeController.text.trim();
        val.operationalHours = operationalHoursController.text.trim();
        val.country = countryController.text.trim();
        val.productCategories = productCategoriesController.text.trim().isEmpty ? null : productCategoriesController.text.trim();
        val.contactNumberDisplay = contactNumberDisplayController.text.trim();
        val.contactNumberVerified = contactNumberVerifiedController.text.trim();
        val.gstNumber = gstNumberController.text.trim().isEmpty ? null : gstNumberController.text.trim();
        val.panNumber = panNumberController.text.trim().isEmpty ? null : panNumberController.text.trim();
      }
    });
  }

  // Validation methods matching Zod schema
  String? validateWarehouseName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Warehouse Name is required.';
    }
    return null;
  }

  String? validateAddress(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Address is required.';
    }
    return null;
  }

  String? validateWarehouseCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Warehouse Code is required.';
    }
    return null;
  }

  String? validateCity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'City is required.';
    }
    return null;
  }

  String? validateCapacity(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Capacity (SQFT) is required.';
    }
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'Capacity must be a number.';
    }
    return null;
  }

  String? validateState(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'State is required.';
    }
    return null;
  }

  String? validateWarehouseType(String? value) {
    if (selectedWarehouseType.value.isEmpty) {
      return 'Warehouse Type is required.';
    }
    return null;
  }

  String? validatePinCode(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Pin Code is required.';
    }
    if (!RegExp(r'^\d{6}$').hasMatch(value.trim())) {
      return 'Pin Code must be 6 digits.';
    }
    return null;
  }

  String? validateOperationalHours(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Operational Hours are required.';
    }
    return null;
  }

  String? validateCountry(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Country is required.';
    }
    return null;
  }

  String? validateContactNumberDisplay(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Display Contact Number is required.';
    }
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'Contact number must be digits.';
    }
    return null;
  }

  String? validateContactNumberVerified(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Verified Contact Number is required.';
    }
    if (!RegExp(r'^\d+$').hasMatch(value.trim())) {
      return 'Contact number must be digits.';
    }
    return null;
  }

  String? validateGSTNumber(String? value) {
    // GST number is optional, but if provided, validate format
    if (value != null && value.trim().isNotEmpty) {
      // Add GST validation logic if needed
      if (value.trim().length != 15) {
        return 'GST number must be 15 characters.';
      }
    }
    return null;
  }

  String? validatePANNumber(String? value) {
    // PAN number is optional, but if provided, validate format
    if (value != null && value.trim().isNotEmpty) {
      if (value.trim().length != 10) {
        return 'PAN number must be 10 characters.';
      }
    }
    return null;
  }

  // File upload methods
  void uploadProductList(String filePath) {
    warehouseDetails.update((val) {
      val?.productListFilePath = filePath;
    });
    Get.snackbar('Success', 'Product List uploaded successfully!');
  }

  void uploadCompanyPAN(String filePath) {
    warehouseDetails.update((val) {
      val?.companyPANFilePath = filePath;
    });
    Get.snackbar('Success', 'Company PAN uploaded successfully!');
  }

  void uploadCompanyGST(String filePath) {
    warehouseDetails.update((val) {
      val?.companyGSTFilePath = filePath;
    });
    Get.snackbar('Success', 'Company GST uploaded successfully!');
  }

  void uploadLogo(String filePath) {
    warehouseDetails.update((val) {
      val?.logoFilePath = filePath;
    });
    Get.snackbar('Success', 'Logo uploaded successfully!');
  }

  // Utility methods
  void resetForm() {
    warehouseDetails.value = WarehouseDetailsModel.empty();
    _initializeControllers();
    selectedWarehouseType.value = '';
  }

  void loadWarehouseDetails(WarehouseDetailsModel details) {
    warehouseDetails.value = details;
    _initializeControllers();
  }

  // Check if warehouse details are valid using model's validation
  bool get isValid => warehouseDetails.value.isValid;

  // Get validation errors
  List<String> get validationErrors => warehouseDetails.value.validationErrors;

  // Clear file paths
  void clearProductListFile() {
    warehouseDetails.update((val) {
      val?.productListFilePath = null;
    });
  }

  void clearCompanyPANFile() {
    warehouseDetails.update((val) {
      val?.companyPANFilePath = null;
    });
  }

  void clearCompanyGSTFile() {
    warehouseDetails.update((val) {
      val?.companyGSTFilePath = null;
    });
  }

  void clearLogoFile() {
    warehouseDetails.update((val) {
      val?.logoFilePath = null;
    });
  }

  // Getters for file status
  bool get hasProductListFile => warehouseDetails.value.productListFilePath != null;
  bool get hasCompanyPANFile => warehouseDetails.value.companyPANFilePath != null;
  bool get hasCompanyGSTFile => warehouseDetails.value.companyGSTFilePath != null;
  bool get hasLogoFile => warehouseDetails.value.logoFilePath != null;
}