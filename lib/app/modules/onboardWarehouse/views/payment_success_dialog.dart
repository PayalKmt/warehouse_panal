import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/login_page/views/login_page_view.dart';

class PaymentSuccessDialog extends StatelessWidget {
  final String transactionId;
  final String totalAmount;

  const PaymentSuccessDialog({
    super.key,
    required this.transactionId,
    required this.totalAmount,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        // Using Material widget for the solid white card look with a clean drop shadow
        child: Material(
          type: MaterialType.card,
          borderRadius: BorderRadius.circular(20),
          elevation: 10,
          shadowColor: Colors.black.withOpacity(0.15),
          child: Container(
            width: Get.width * 0.3,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 32.0,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // --- Icon Area ---
                  Center(
                    child: Container(
                      height: 60,
                      width: 60,
                      decoration: const BoxDecoration(
                        color: Color(0xFFFFCC80), // Light Orange Background
                        shape: BoxShape.circle,
                      ),
                      margin: const EdgeInsets.only(bottom: 16),
                      child: const Icon(
                        // Icon matching the visual representation of a card/wallet
                        Icons.credit_card_outlined,
                        color: Color(0xFFF97316), // Darker Orange Icon
                        size: 32,
                      ),
                    ),
                  ),

                  // --- Title ---
                  Text(
                    "Payment Successful!",
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),

                  const SizedBox(height: 32),

                  // --- Details Section (Inline Rows) ---
                  // Transaction ID Row
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Transaction ID",
                          style: TextStyle(color: Colors.black54, fontSize: 14),
                        ),
                        Text(
                          transactionId,
                          style: const TextStyle(
                            fontWeight: FontWeight.w600,
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Payment Amount Row
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Payment Amount",
                          style: TextStyle(color: Colors.black54, fontSize: 14),
                        ),
                        Text(
                          totalAmount,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // --- OK Button (Gradient) ---
                  GestureDetector(
                    onTap: () {
                      Get.back(); // Close the dialog using GetX
                      Get.offAll(
                        () => LoginPageView(),
                        transition: Transition.rightToLeftWithFade,
                        duration: Duration(milliseconds: 600),
                        curve: Curves.easeInOut,
                      );
                    },
                    child: Container(
                      height: 40,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        // Applying the orange gradient from the image
                        gradient: const LinearGradient(
                          colors: [
                            Color(0xFFFFB74D), // Light orange
                            Color(0xFFF97316), // Darker orange
                          ],
                          begin: Alignment.centerLeft,
                          end: Alignment.centerRight,
                        ),
                        // Adding button shadow for a 'floating' effect
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFF97316).withOpacity(0.4),
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Text(
                        "OK",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          fontSize: 18,
                          letterSpacing: 1,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
