import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;
import '../../../services/apiServices/promo_code_api_service.dart';
import '../promo_code_model.dart';

class PromotionalManagementController extends GetxController {
  final PromoCodeApiService promoCodeService = PromoCodeApiService(client: http.Client());

  // Form controllers
  final TextEditingController codeController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController validFromController = TextEditingController();
  final TextEditingController validTillController = TextEditingController();
  final TextEditingController usageLimitController = TextEditingController();

  // State variables
  final promoCodes = <PromoCode>[].obs;
  final isLoading = false.obs;
  final selectedPromoCode = Rxn<PromoCode>();
  DateTime? selectedFromDate;
  DateTime? selectedTillDate;
  String warehouseId = 'a2c6de5f-e669-4c9d-a529-e7f749ac0d1d';

  @override
  void onInit() {
    super.onInit();
    fetchPromoCodes();
  }

  @override
  void onClose() {
    codeController.dispose();
    discountController.dispose();
    validFromController.dispose();
    validTillController.dispose();
    usageLimitController.dispose();
    super.onClose();
  }

  Future<void> fetchPromoCodes() async {
    try {
      isLoading(true);
      final codes = await promoCodeService.getPromoCodes(warehouseId);
      promoCodes.assignAll(codes);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch promo codes: ${e.toString()}');
    } finally {
      isLoading(false);
    }
  }

  Future<void> selectDate(BuildContext context, bool isFromDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: isFromDate
          ? selectedFromDate ?? DateTime.now()
          : selectedTillDate ?? (selectedFromDate ?? DateTime.now()),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: Colors.blue,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: Colors.blue),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      if (isFromDate) {
        selectedFromDate = picked;
        validFromController.text = DateFormat('yyyy-MM-dd').format(picked);
      } else {
        if (selectedFromDate == null || picked.isAfter(selectedFromDate!)) {
          selectedTillDate = picked;
          validTillController.text = DateFormat('yyyy-MM-dd').format(picked);
        } else {
          Get.snackbar('Warning', 'End date must be after start date');
        }
      }
    }
  }

  Future<void> createPromoCode() async {
    try {
      if (selectedFromDate == null || selectedTillDate == null) {
        throw Exception('Please select both start and end dates');
      }

      final promoCode = PromoCode(
        promoCodeId: '',
        code: codeController.text.trim().toUpperCase(),
        discountPercentage: double.parse(discountController.text),
        startDate: selectedFromDate!,
        endDate: selectedTillDate!,
        warehouseId: warehouseId,
        usageLimit: usageLimitController.text.isNotEmpty
            ? int.parse(usageLimitController.text)
            : null,
      );

      await promoCodeService.createPromoCode(promoCode);
      Get.snackbar('Success', 'Promo code created successfully');
      fetchPromoCodes();
      clearForm();
    } catch (e) {
      Get.snackbar('Error', 'Failed to create promo code: ${e.toString()}');
    }
  }

  Future<void> updatePromoCode() async {
    try {
      if (selectedPromoCode.value == null) return;
      if (selectedFromDate == null || selectedTillDate == null) {
        throw Exception('Please select both start and end dates');
      }

      final updatedCode = selectedPromoCode.value!.copyWith(
        code: codeController.text.trim().toUpperCase(),
        discountPercentage: double.parse(discountController.text),
        startDate: selectedFromDate!,
        endDate: selectedTillDate!,
        usageLimit: usageLimitController.text.isNotEmpty
            ? int.parse(usageLimitController.text)
            : null,
      );

      await promoCodeService.updatePromoCode(
        selectedPromoCode.value!.promoCodeId,
        updatedCode,
      );
      Get.snackbar('Success', 'Promo code updated successfully');
      fetchPromoCodes();
      clearForm();
    } catch (e) {
      Get.snackbar('Error', 'Failed to update promo code: ${e.toString()}');
    }
  }

  Future<void> deletePromoCode(String promoCodeId) async {
    try {
      await promoCodeService.deletePromoCode(promoCodeId);
      Get.snackbar('Success', 'Promo code deleted successfully');
      fetchPromoCodes();
    } catch (e) {
      Get.snackbar('Error', 'Failed to delete promo code: ${e.toString()}');
    }
  }

  Future<void> validatePromoCode(String code) async {
    try {
      final promoCode = await promoCodeService.validatePromoCode(
        code,
        warehouseId,
      );
      if (promoCode != null) {
        Get.snackbar('Valid', 'Promo code is valid: ${promoCode.discountPercentage}% off');
      } else {
        Get.snackbar('Invalid', 'Promo code is not valid');
      }
    } catch (e) {
      Get.snackbar('Error', 'Failed to validate promo code: ${e.toString()}');
    }
  }

  void loadPromoCodeForEditing(PromoCode promoCode) {
    selectedPromoCode.value = promoCode;
    codeController.text = promoCode.code;
    discountController.text = promoCode.discountPercentage.toString();
    validFromController.text = DateFormat('yyyy-MM-dd').format(promoCode.startDate);
    validTillController.text = DateFormat('yyyy-MM-dd').format(promoCode.endDate);
    selectedFromDate = promoCode.startDate;
    selectedTillDate = promoCode.endDate;
    usageLimitController.text = promoCode.usageLimit?.toString() ?? '';
  }

  void clearForm() {
    codeController.clear();
    discountController.clear();
    validFromController.clear();
    validTillController.clear();
    usageLimitController.clear();
    selectedFromDate = null;
    selectedTillDate = null;
    selectedPromoCode.value = null;
  }

  String getStatus(PromoCode promoCode) {
    final now = DateTime.now();
    if (now.isBefore(promoCode.startDate)) return 'Pending';
    if (now.isAfter(promoCode.endDate)) return 'Expired';
    return 'Active';
  }

  String getUsageText(PromoCode promoCode) {
    // This would need actual usage data from your backend
    return '0 / ${promoCode.usageLimit ?? '∞'}';
  }

  void showAddEditPromoDialog(BuildContext context, {PromoCode? promoCode}) {
    if (promoCode != null) {
      loadPromoCodeForEditing(promoCode);
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(promoCode == null ? 'Add Promo Code' : 'Edit Promo Code'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: codeController,
                decoration: const InputDecoration(
                  labelText: 'Promo Code',
                  hintText: 'e.g. SUMMER25',
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: discountController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Discount (%)',
                        hintText: '10',
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: usageLimitController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Usage Limit',
                        hintText: 'Leave empty for unlimited',
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: validFromController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Valid From',
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.calendar_today),
                          onPressed: () => selectDate(context, true),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: validTillController,
                      readOnly: true,
                      decoration: InputDecoration(
                        labelText: 'Valid Till',
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.calendar_today),
                          onPressed: () => selectDate(context, false),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Get.back();
              clearForm();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (promoCode == null) {
                await createPromoCode();
              } else {
                await updatePromoCode();
              }
              Get.back();
            },
            child: Text(promoCode == null ? 'Create' : 'Update'),
          ),
        ],
      ),
    );
  }

  void showDeleteConfirmationDialog(BuildContext context, String promoCodeId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Promo Code'),
        content: const Text('Are you sure you want to delete this promo code?'),
        actions: [
          TextButton(
            onPressed: () => Get.back(),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              await deletePromoCode(promoCodeId);
              Get.back();
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}