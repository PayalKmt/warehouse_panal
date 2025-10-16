import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/login_page_controller.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginPageView extends GetView<LoginPageController> {
  const LoginPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // Left side with image and text
          Container(
            decoration: BoxDecoration(color: Colors.white),
            width: Get.width * 0.5,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Image(
                    image: const AssetImage('images/logo.png'),
                    width: Get.width * 0.15,
                    height: Get.width * 0.07,
                  ),
                  const SizedBox(height: 8),
                  SizedBox(
                    height: Get.height * 0.8,
                    // color: Colors.blue,
                    child: Column(
                      children: [
                        CarouselSlider(
                          items:
                              controller.images
                                  .map(
                                    (url) => ClipRRect(
                                      borderRadius: BorderRadius.circular(5),
                                      child: Image.network(
                                        url,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                      ),
                                    ),
                                  )
                                  .toList(),
                          options: CarouselOptions(
                            height: Get.height * 0.76,
                            enlargeCenterPage: true,
                            viewportFraction: 1,
                            enableInfiniteScroll: false,
                            autoPlay: true, // 🔴 manual only
                            onPageChanged: controller.updateIndex,
                          ),
                          carouselController: controller.carouselController,
                        ),
                        SizedBox(height: 10),
                        Obx(
                          () => Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: List.generate(
                              controller.images.length,
                              (index) => GestureDetector(
                                onTap:
                                    () => controller.carouselController
                                        .animateToPage(index), // 🔥 tap to jump
                                child: AnimatedContainer(
                                  duration: const Duration(milliseconds: 40),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 4,
                                  ),
                                  width:
                                      controller.currentIndex.value == index
                                          ? 16
                                          : 8,
                                  height: 8,
                                  decoration: BoxDecoration(
                                    color:
                                        controller.currentIndex.value == index
                                            ? Colors.black
                                            : Colors.grey,
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  // const SizedBox(height: 30),
                  // const Text(
                  //   'Login Now & Enjoy High Margins',
                  //   style: TextStyle(
                  //     fontSize: 20,
                  //     fontWeight: FontWeight.bold,
                  //     color: Color(0xFF4A463E),
                  //   ),
                  // ),
                ],
              ),
            ),
          ),

          // Right side with the login form
          Expanded(
            flex: 1,
            child: Center(
              child: Container(
                width: Get.width * 0.42,
                padding: const EdgeInsets.all(40),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12.withValues(alpha: 0.15),
                      blurRadius: 25,
                      spreadRadius: 2,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Obx(() {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        controller.currentStep.value == 0
                            ? 'Welcome Back 👋'
                            : 'OTP Verification',
                        style: TextStyle(
                          fontSize: 50.sp,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                      ),
                      SizedBox(height: 12.h),
                      Text(
                        controller.currentStep.value == 0
                            ? 'Login to continue managing your deliveries and earnings.'
                            : 'Please enter the OTP sent to your mobile number.',
                        style: TextStyle(fontSize: 25.sp, color: Colors.grey),
                      ),
                      SizedBox(height: 55.h),

                      // Input Fields
                      if (controller.currentStep.value == 0)
                        _buildMobileNumberForm()
                      else
                        _buildOtpForm(),

                      SizedBox(height: 35.h),

                      // Login / Verify Button
                      Obx(
                        () =>
                            controller.isLoading.value
                                ? const Center(
                                  child: CircularProgressIndicator(
                                    color: Colors.orange,
                                  ),
                                )
                                : Container(
                                  decoration: BoxDecoration(
                                    gradient: const LinearGradient(
                                      colors: [
                                        Color(0xFFFF8307),
                                        Color(0xFFFF8E53),
                                      ],
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                    ),
                                    borderRadius: BorderRadius.circular(15.r),
                                  ),
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.transparent,
                                      shadowColor: Colors.transparent,
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 18,
                                      ),
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(
                                          15.r,
                                        ),
                                      ),
                                    ),
                                    onPressed: () {
                                      if (controller.currentStep.value == 0) {
                                        controller.generateOtp();
                                        controller.sendOtp();
                                      } else {
                                        controller.verifyOtp();
                                      }
                                    },
                                    child: Text(
                                      controller.currentStep.value == 0
                                          ? 'LOGIN'
                                          : 'VERIFY',
                                      style: TextStyle(
                                        fontSize: 25.sp,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                      ),

                      SizedBox(height: 20.h),

                      if (controller.currentStep.value == 1)
                        TextButton(
                          onPressed: () => controller.goBackToMobileForm(),
                          child: const Text('Go Back'),
                        ),

                      // Extra Links
                      if (controller.currentStep.value == 0) ...[
                        SizedBox(height: 15.h),
                        // Align(
                        //   alignment: Alignment.centerRight,
                        //   child: TextButton(
                        //     onPressed: () {},
                        //     child: const Text(
                        //       "Forgot Password?",
                        //       style: TextStyle(color: Colors.redAccent),
                        //     ),
                        //   ),
                        // ),
                        SizedBox(height: 10.h),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Don’t have an account? "),
                            TextButton(
                              onPressed: () {},
                              child: const Text(
                                "Sign Up",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFFFF8307),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ],
                  );
                }),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNumberForm() {
    return TextFormField(
      controller: controller.mobileNumberController,
      keyboardType: TextInputType.phone,
      decoration: InputDecoration(
        labelText: 'Mobile Number',
        prefixIcon: Container(
          margin: const EdgeInsets.all(8),
          decoration: const BoxDecoration(
            color: Color(0xFFFFF0E6),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.phone, color: Colors.deepOrange),
        ),
        filled: true,
        fillColor: const Color(0xFFFDFDFD),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.deepOrange, width: 1.5),
        ),
      ),
    );
  }

  Widget _buildOtpForm() {
    return TextFormField(
      controller: controller.otpController,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: 'Enter OTP',
        prefixIcon: const Icon(Icons.dialpad, color: Colors.deepOrange),
        filled: true,
        fillColor: const Color(0xFFFDFDFD),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.deepOrange, width: 1.5),
        ),
      ),
    );
  }
}
