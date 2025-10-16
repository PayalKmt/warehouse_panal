import 'package:carousel_slider/carousel_controller.dart';
import 'package:carousel_slider/carousel_options.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/services/apiServices/checkLoginExist.dart';
import 'dart:math';
import '../../../services/apiServices/warehouse_otp_verification_api_service.dart';
import '../../../services/getStorage/get_storage.dart';

class LoginPageController extends GetxController {
  final storage = StorageService();
  final loginCredential = Checkloginexist();

  final mobileNumberController = TextEditingController();
  final otpController = TextEditingController();
  final RxBool isLoading = false.obs;
  final RxInt currentStep = 0.obs; // 0 for mobile input, 1 for OTP input
  final fast2Sms = Fast2SmsService(apiKey: dotenv.env['API_KEY'] ?? '');

  final CarouselSliderController carouselController =
      CarouselSliderController();
  final count = 0.obs;
  var currentIndex = 0.obs;

  final List<String> images = [
    'images/slider1.png',
    'images/slider2.png',
    'images/slider4.png',
    'images/slider5.png',
    'images/slider3.png',
  ];
  void updateIndex(int index, CarouselPageChangedReason reason) {
    currentIndex.value = index;
  }

  int generateOtp() {
    final random = Random();
    var otp = 1000 + random.nextInt(9000); // ensures 4-digit number
    storage.saveOTP(otp.toString());
    return otp;
  }

  // Simulates sending an OTP to the entered mobile number.
  void sendOtp() async {
    if (storage.getUserToken() == "") {
      Get.snackbar(
        'Error',
        'Please Register Yourself.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
    final mobileNumber = mobileNumberController.text;
    if (mobileNumber.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter a mobile number.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;
    int statusCode = await loginCredential.checkWarehouseExist(mobileNumber);
    if (statusCode == 200) {
      currentStep.value = 1;
      Get.snackbar(
        'Success',
        'OTP sent to $mobileNumber.Your OTP : ${storage.getOTP()}.',
        snackPosition: SnackPosition.BOTTOM,
      );
      loginCredential.tokenReceive("${storage.getWarehouseId()}", mobileNumber);
      isLoading.value = false;
    } else {
      Get.snackbar(
        'Error',
        'Something Went Wrong!.',
        snackPosition: SnackPosition.BOTTOM,
      );
    }
  }

  // Simulates OTP verification.
  void verifyOtp() async {
    final otp = otpController.text;

    if (otp.isEmpty) {
      Get.snackbar(
        'Error',
        'Please enter the OTP.',
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    isLoading.value = true;

    try {
      var generatedOTP = storage.getOTP();
      if (otp == generatedOTP) {
        Get.snackbar(
          'Success',
          'Login successful!',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        // Example navigation
        Get.offAllNamed('/home');
      } else {
        Get.snackbar(
          'Error',
          'Invalid OTP. Please try again.',
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );
      }
    } finally {
      isLoading.value = false;
    }
  }

  void goBackToMobileForm() {
    currentStep.value = 0;
  }

  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {
    mobileNumberController.dispose();
    otpController.dispose();
    super.onClose();
  }

  void increment() => count.value++;
}
