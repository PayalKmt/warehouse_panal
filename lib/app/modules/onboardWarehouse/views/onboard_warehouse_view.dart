import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/views/review_submit_view.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/views/subscription_plan_view.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/views/user_assignment_view.dart';
import 'package:warehouse_panel/app/modules/onboardWarehouse/views/warehouse_details_view.dart';

import '../../app_drawer.dart';
import '../controllers/onboard_warehouse_controller.dart';

class OnboardWarehouseView extends GetView<OnboardWarehouseController> {
  OnboardWarehouseView({super.key});

  final List<String> stepTitles = [
    'Warehouse Details',
    'Subscription Plan',
    'User Assignment',
    'Review & Submit',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // drawer: AppDrawer(),
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: Text('Onboard Warehouse',style: TextStyle(fontSize: 40.sp),),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back,size: 30.sp,),
          onPressed: () {
            Get.back(); // Navigate back using GetX
            // Or Navigator.pop(context); if not using GetX
          },
        ),
        // backgroundColor: Colors.blueAccent,
        elevation: 0,
        actions: [
          // --- New Load Draft Button ---
          IconButton(
            icon: const Icon(Icons.download, color: Colors.white),
            onPressed: () {
              // Show a dialog to get the draft ID
              Get.defaultDialog(
                  title: "Load Draft",
                  content: TextField(
                    controller: TextEditingController(), // Use a temporary controller for the dialog
                    decoration: const InputDecoration(hintText: "Enter Draft ID"),
                    onChanged: (value) {
                      // Store the value temporarily, or pass it directly to loadDraft
                      Get.find<OnboardWarehouseController>().currentDraftId.value = value;
                    },
                  ),
                  textConfirm: "Load",
                  textCancel: "Cancel",
                  confirmTextColor: Colors.white,
                  onConfirm: () {
                    final draftId = Get.find<OnboardWarehouseController>().currentDraftId.value ?? '';
                    Get.back(); // Close dialog
                    controller.loadDraft(draftId);
                  },
                  onCancel: () {
                    Get.find<OnboardWarehouseController>().currentDraftId.value = null; // Clear if cancelled
                  }
              );
            },
            tooltip: 'Load Draft',
          ),
          // --- End New Load Draft Button ---
        ],
      ),
      body: Column(
        children: [
          // Step indicator
          SizedBox(height: 20.h,),
          Container(
            width: Get.width * 0.8,
            color: Colors.grey[200],
            // padding: const EdgeInsets.symmetric(vertical: 16.0),
            child: Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(stepTitles.length, (index) {
                  return GestureDetector(
                    onTap: () => controller.goToStep(index),
                    child: Column(
                      children: [
                        SizedBox(height: 10.h,),
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 6.w,vertical: 6.h),
                          decoration: BoxDecoration(
                            color: controller.currentStep.value >= index
                                ? Color(0xFFFF8307)
                                : Colors.grey,
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(color: Colors.white,fontSize: 18.sp),
                          ),
                        ),
                        // const SizedBox(height: 8),
                        Text(
                          stepTitles[index],
                          style: TextStyle(
                            fontWeight: controller.currentStep.value == index
                                ? FontWeight.bold
                                : FontWeight.normal,
                            color: controller.currentStep.value >= index
                                ? Color(0xFFFF8307)
                                : Colors.grey[700],
                            fontSize: 18.sp
                          ),
                        ),
                        SizedBox(height: 12.h)
                      ],
                    ),
                  );
                }),
              ),
            ),
          ),
          SizedBox(height: 30.h,),
          Expanded(
            child: PageView(
              controller: controller.pageController,
              physics: const NeverScrollableScrollPhysics(), // Disable swipe
              onPageChanged: (index) {
                controller.currentStep.value = index;
              },
              children: [
                WarehouseDetailsView(),
                SubscriptionPlanView(),
                UserAssignmentView(),
                ReviewSubmitView(),
              ],
            ),
          ),
          // Navigation Buttons
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15.w, vertical: 15.h),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withValues(alpha: 6),
                  spreadRadius: 2.r,
                  blurRadius: 5.r,
                  offset: const Offset(0, -3),
                ),
              ],
            ),
            child: Obx(
                  () => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (controller.currentStep.value > 0)
                    ElevatedButton(
                      onPressed: controller.previousStep,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.grey,
                        padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Icon(Icons.arrow_back, color: Colors.white,),
                          Text(
                            'Back',
                            style: TextStyle(color: Colors.white,fontSize: 20.sp),
                          )
                        ],
                      ),
                    ),
                  // if (controller.currentStep.value < 3)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text("If you have registered already?",style: TextStyle(fontSize: 22.sp),),
                      TextButton(
                        onPressed: () {
                          Get.toNamed('/login-page');
                        },
                        child: Text(
                          "Login In",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFF8307),
                            fontSize: 22.sp
                          ),
                        ),
                      ),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: controller.nextStep,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFF8307),
                      padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.r)),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        Text(
                          controller.currentStep.value == 3 ? 'Submit' : 'Next',
                          style: TextStyle(color: Colors.white,fontSize: 20.sp),
                        ),
                        Icon(Icons.arrow_forward, color: Colors.white,)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
