import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:path_provider/path_provider.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:warehouse_panel/app/modules/onboardWarehouse/controllers/subscription_plan_controller.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/controllers/user_assignment_controller.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/controllers/warehouse_details_controller.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/views/payment_success_dialog.dart';
import 'package:warehouse_panel/app/services/apiServices/payment_service.dart';
import 'package:warehouse_panel/app/services/getStorage/get_storage.dart';
import '../../../services/apiServices/onboard_warehouse_api_service.dart';
import '../models/subscriptionPlanModel.dart';
// import '../models/userAssignmentModel.dart';
import '../models/warehouseDetailsModel.dart';

Timer? _pollTimer;

class OnboardWarehouseController extends GetxController {
  final storage = StorageService();
  var currentStep = 0.obs;
  final PageController pageController = PageController();
  static const String baseUrl =
      'http://127.0.0.1:5001/sales-yatra/us-central1/app/api';

  late WarehouseDetailsController warehouseDetailsController;
  late SubscriptionPlanController subscriptionPlanController;
  late UserAssignmentController userAssignmentController;
  final onboardingApiService = OnboardingApiService(baseUrl: baseUrl);

  // Rx variable to store the draft ID if a draft is saved
  var currentDraftId = Rxn<String>();

  var isProcessing = false.obs;
  var upiLink = ''.obs;
  var orderId = ''.obs;
  var paid = false.obs;
  var loading = false.obs;
  final PaymentService _paymentService = PaymentService();

  var items =
      [
        {"name": "Wireless Mouse", "qty": 1, "price": 499.0},
        {"name": "Laptop Bag", "qty": 1, "price": 899.0},
      ].obs;

  // UPI Payment Link (for QR)
  late String upiPaymentLink;

  // UI state
  final RxBool isLoading = false.obs;

  /// 👉 Function to generate and save PDF
  Future<File> generateInvoice() async {
    final pdf = pw.Document();

    // Total calculate
    double total = items.fold(
      0,
      (sum, item) => sum + (item['price'] as double) * (item['qty'] as int),
    );

    pdf.addPage(
      pw.Page(
        build:
            (context) => pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              children: [
                pw.Text(
                  "Sales Yatra Pvt. Ltd.",
                  style: pw.TextStyle(
                    fontSize: 18,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  "2nd Floor, Tech Park, Bangalore\nPhone: +91 98765 43210",
                ),
                pw.SizedBox(height: 20),
                pw.Text(
                  "Invoice: ${orderId.value}",
                  style: pw.TextStyle(
                    fontSize: 14,
                    fontWeight: pw.FontWeight.bold,
                  ),
                ),
                pw.Text(
                  "Customer: ${warehouseDetailsController.warehouseNameController.value}",
                ),
                pw.SizedBox(height: 20),
                pw.TableHelper.fromTextArray(
                  headers: ["Item", "Qty", "Price", "Total"],
                  data:
                      items.map((e) {
                        double itemTotal =
                            (e['qty'] as int) * (e['price'] as double);
                        return [
                          e['name'].toString(),
                          e['qty'].toString(),
                          "Rs.${e['price']}",
                          "Rs.${itemTotal.toStringAsFixed(2)}",
                        ];
                      }).toList(),
                ),
                pw.SizedBox(height: 20),
                pw.Align(
                  alignment: pw.Alignment.centerRight,
                  child: pw.Text(
                    "Grand Total: Rs${total.toStringAsFixed(2)}",
                    style: pw.TextStyle(
                      fontSize: 16,
                      fontWeight: pw.FontWeight.bold,
                    ),
                  ),
                ),
                pw.SizedBox(height: 40),
                pw.Text(
                  "Thank you for shopping with us!",
                  style: pw.TextStyle(fontSize: 12),
                ),
              ],
            ),
      ),
    );
    // Save file to local directory
    final dir = await getApplicationDocumentsDirectory();
    final file = File("${dir.path}/invoice_${orderId.value}.pdf");
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  Future<void> createAndSendInvoice() async {
    final file = await generateInvoice();

    await _paymentService.sendInvoiceToBackend(file, 'rr2840786@gmail.com');
  }

  void checkStatus() async {
    if (orderId.value.isEmpty) return;
    print("Order Id:${orderId.value}");
    try {
      final response = await _paymentService.getPaymentStatus(orderId.value);
      print("CheckStatus:${response}");
      if (response['paid'] == true && !paid.value) {
        paid.value = true;
        await storage.savePaid(true);
        _pollTimer?.cancel();

        print("Get Order Id :${storage.getOrderId()}");

        Get.dialog(
          PaymentSuccessDialog(
            transactionId: '12345678',
            totalAmount: '123.00',
          ),
          barrierDismissible: false, // dialog tap karke band na ho
        );
      } else {
        print(response);
      }
    } catch (e) {
      print('Error polling status: $e');
    }
  }

  void createPayment({
    required double
    amount, // amount in rupees as double from double.parse(total)
    required String storeName,
  }) async {
    loading.value = true;
    upiLink.value = '';
    orderId.value = '';
    paid.value = false;

    try {
      final response = await _paymentService.createPayment(
        amount: (amount * 100).round(), // Convert rupees to paise
        storeName: storeName,
      );

      upiLink.value = response['url'];
      orderId.value = response['sessionId'];

      // Start polling
      _pollTimer?.cancel();
      _pollTimer = Timer.periodic(Duration(seconds: 3), (_) => checkStatus());
    } catch (e) {
      Get.snackbar('Error', e.toString());
    } finally {
      loading.value = false;
    }
  }

  @override
  void onInit() {
    super.onInit();
    isLoading.value = true;
    warehouseDetailsController = Get.find<WarehouseDetailsController>();
    subscriptionPlanController = Get.find<SubscriptionPlanController>();
    userAssignmentController = Get.find<UserAssignmentController>();
    createPayment(
      amount: double.parse(subscriptionPlanController.priceController.text),
      storeName: "Center hub",
    );
  }

  void nextStep() {
    bool isValid = false;
    switch (currentStep.value) {
      case 0: // Warehouse Details
        isValid = warehouseDetailsController.validateAndSave();
        break;
      case 1: // Subscription Plan
        isValid = subscriptionPlanController.validateAndSave();
        break;
      case 2: // User Assignment
        isValid = userAssignmentController.validateAndSave();
        break;
      case 3: // Review & Submit
        isValid = true; // No validation needed for review
        break;
    }

    if (isValid && currentStep.value < 3) {
      currentStep.value++;
      pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    } else if (isValid && currentStep.value == 3) {
      submitForm();
    }
  }

  void previousStep() {
    if (currentStep.value > 0) {
      currentStep.value--;
      pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeIn,
      );
    }
  }

  void goToStep(int step) {
    currentStep.value = step;
    pageController.jumpToPage(step);
  }

  Future<void> submitForm() async {
    //TODO: Loader add krna hai

    // Validate all steps before submission
    // if (!warehouseDetailsController.validateAndSave()) {
    //   Get.snackbar('Validation Error', 'Please fix warehouse details errors.',
    //       backgroundColor: Colors.red, colorText: Colors.white);
    //   goToStep(0);
    //   return;
    // }
    //
    // if (!subscriptionPlanController.validateAndSave()) {
    //   Get.snackbar('Validation Error', 'Please fix subscription plan errors.',
    //       backgroundColor: Colors.red, colorText: Colors.white);
    //   goToStep(1);
    //   return;
    // }
    //
    // if (!userAssignmentController.validateAndSave()) {
    //   Get.snackbar('Validation Error', 'Please fix user assignment errors.',
    //       backgroundColor: Colors.red, colorText: Colors.white);
    //   goToStep(2);
    //   return;
    // }

    // Collect all data from individual controllers
    final allData = {
      'warehouseDetails':
          warehouseDetailsController.warehouseDetails.value.toJson(),
      'subscriptionPlan':
          subscriptionPlanController.subscriptionPlan.value.toJson(),
      'userAssignments': userAssignmentController.getAssignmentsJson(),
    };

    print('Attempting to submit data: ${jsonEncode(allData)}');

    try {
      // Call service layer
      final warehouseExistData = await onboardingApiService.checkWarehouseExist(
        warehouseDetailsController.contactNumberDisplayController.text,
      );

      if (warehouseExistData != 200) {
        final response = await onboardingApiService.submitOnboarding(allData);

        // Success flow
        Get.snackbar(
          'Success',
          response['message'] ?? 'Onboarding data submitted!',
        );
        print('Backend response: $response');
        print("Warehouse id ${response['warehouseId']}");
        await storage.saveWarehouseId(response['warehouseId']);

        String phoneNum =
            warehouseDetailsController.contactNumberDisplayController.text;
        String uid = storage.getWarehouseId() ?? "Unknown Id";
        await onboardingApiService.tokenReceive(uid, phoneNum);

        // Show success dialog
        Get.defaultDialog(
          title: "Submission Complete",
          middleText:
              response['message'] ?? "Warehouse onboarded successfully!",
          textConfirm: "Go to Home",
          confirmTextColor: Colors.white,
          buttonColor: Colors.green,
          onConfirm: () {
            Get.back();
            resetForm(); // Reset form after successful submission
            Get.offAllNamed('/home');
          },
          barrierDismissible: false,
        );
      }
    } catch (e) {
      Get.snackbar(
        'Network Error',
        'Could not connect to the server. Please check your internet connection.',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      print('Exception during submission: $e');
    }
  }

  Future<void> saveAsDraft() async {
    // Collect current data for draft
    final draftData = {
      'draftId': currentDraftId.value,
      'warehouseDetails':
          warehouseDetailsController.warehouseDetails.value.toJson(),
      'subscriptionPlan':
          subscriptionPlanController.subscriptionPlan.value.toJson(),
      'userAssignments': userAssignmentController.getAssignmentsJson(),
      'currentStep': currentStep.value,
    };

    print('Attempting to save draft: ${jsonEncode(draftData)}');

    try {
      final response = await http.post(
        Uri.parse('$baseUrl/onboardWarehouse/saveDraft'),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(draftData),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final responseBody = jsonDecode(response.body);
        Get.snackbar(
          'Saved',
          responseBody['message'] ?? 'Current progress saved as draft!',
        );
        print('Backend draft response: ${response.body}');

        if (responseBody['draftId'] != null) {
          currentDraftId.value = responseBody['draftId'];
        }
      } else {
        final errorBody = jsonDecode(response.body);
        Get.snackbar(
          'Error',
          errorBody['message'] ??
              'Failed to save draft. Status: ${response.statusCode}',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        print('Backend draft error: ${response.body}');
      }
    } catch (e) {
      Get.snackbar(
        'Network Error',
        'Could not connect to the server to save draft. Please check your internet connection.',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      print('Exception during draft save: $e');
    }
  }

  Future<void> loadDraft(String draftId) async {
    if (draftId.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter a Draft ID to load.',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    try {
      final response = await http.get(
        Uri.parse('$baseUrl/onboardWarehouse/getDraft/$draftId'),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final responseBody = jsonDecode(response.body);
        final Map<String, dynamic> draftData = responseBody['data'];

        // Update currentDraftId
        currentDraftId.value = draftId;

        // Populate WarehouseDetailsController
        if (draftData['warehouseDetails'] != null) {
          final whDetails = WarehouseDetailsModel.fromJson(
            draftData['warehouseDetails'],
          );
          warehouseDetailsController.loadWarehouseDetails(whDetails);
        }

        // Populate SubscriptionPlanController
        if (draftData['subscriptionPlan'] != null) {
          final subPlan = SubscriptionPlanModel.fromJson(
            draftData['subscriptionPlan'],
          );
          subscriptionPlanController.loadSubscriptionPlan(subPlan);
        }

        // Populate UserAssignmentController
        if (draftData['userAssignments'] != null) {
          userAssignmentController.loadAssignmentsFromJson(
            draftData['userAssignments'],
          );
        }

        // Restore current step
        if (draftData['currentStep'] != null) {
          currentStep.value = draftData['currentStep'];
        }

        Get.snackbar(
          'Success',
          responseBody['message'] ?? 'Draft loaded successfully!',
        );
        print('Backend draft loaded: ${response.body}');

        // Navigate to the saved step
        goToStep(currentStep.value);
      } else {
        final errorBody = jsonDecode(response.body);
        Get.snackbar(
          'Error',
          errorBody['message'] ??
              'Failed to load draft. Status: ${response.statusCode}',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
        );
        print('Backend error loading draft: ${response.body}');
      }
    } catch (e) {
      Get.snackbar(
        'Network Error',
        'Could not connect to the server to load draft. Please check your internet connection.',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      print('Exception during draft load: $e');
    }
  }

  void resetForm() {
    // Reset all controllers
    warehouseDetailsController.resetForm();
    subscriptionPlanController.resetForm();
    userAssignmentController.clearAllAssignments();

    // Reset current step and draft ID
    currentStep.value = 0;
    currentDraftId.value = null;
    pageController.jumpToPage(0);
  }

  // Validation methods for review step
  Map<String, List<String>> getValidationSummary() {
    final errors = <String, List<String>>{};

    // Warehouse details validation
    final warehouseErrors = warehouseDetailsController.validationErrors;
    if (warehouseErrors.isNotEmpty) {
      errors['Warehouse Details'] = warehouseErrors;
    }

    // Subscription plan validation
    if (!subscriptionPlanController.subscriptionPlan.value.isValid) {
      errors['Subscription Plan'] = [
        'Please complete subscription plan details',
      ];
    }

    // User assignments validation
    if (userAssignmentController.hasAssignments) {
      for (
        int i = 0;
        i < userAssignmentController.userAssignments.length;
        i++
      ) {
        if (!userAssignmentController.userAssignments[i].isValid) {
          errors['User Assignment ${i + 1}'] =
              userAssignmentController.userAssignments[i].validationErrors;
        }
      }
    }

    return errors;
  }

  bool get isFormComplete {
    return warehouseDetailsController.isValid &&
        subscriptionPlanController.subscriptionPlan.value.isValid &&
        (!userAssignmentController.hasAssignments ||
            userAssignmentController.userAssignments.every(
              (user) => user.isValid,
            ));
  }

  // Statistics for review step
  Map<String, dynamic> getFormSummary() {
    return {
      'warehouseName':
          warehouseDetailsController.warehouseDetails.value.warehouseName,
      'warehouseCode':
          warehouseDetailsController.warehouseDetails.value.warehouseCode,
      'subscriptionPlan':
          subscriptionPlanController.subscriptionPlan.value.planName,
      'billingCycle':
          subscriptionPlanController.subscriptionPlan.value.billingCycle,
      'price': subscriptionPlanController.subscriptionPlan.value.price,
      'totalUsers': userAssignmentController.totalAssignments,
      'roleCounts': userAssignmentController.roleCounts,
      'userTypeCounts': userAssignmentController.userTypeCounts,
    };
  }

  @override
  void onReady() {
    super.onReady();
    isLoading.value = false;
  }

  @override
  void onClose() {
    pageController.dispose();
    _pollTimer?.cancel();
    super.onClose();
  }
}
