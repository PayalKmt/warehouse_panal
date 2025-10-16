import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../../../features/app_loader.dart';
import '../controllers/onboard_warehouse_controller.dart';
import '../models/userAssignmentModel.dart';

class ReviewSubmitView extends GetView<OnboardWarehouseController> {
  ReviewSubmitView({super.key});

  final Color primaryColor = Color(0xFFFF8307);
  final Color accentColor = Color(0xFFFF8307);
  final Color cardColor = Colors.white;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(horizontal: Get.width * 0.1),
      child: Obx(
            () => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Title
            Text(
              'Review & Submit',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.w800,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Please check all the details carefully before final submission.',
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 24),

            // 1. Warehouse Details & Subscription Plan in ONE ROW
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Warehouse Details (Left Column)
                Expanded(
                  child: _buildSectionCard(
                    title: 'Warehouse Details',
                    icon: Icons.business,
                    children: _buildWarehouseDetailsList(),
                  ),
                ),
                const SizedBox(width: 20), // Spacer between the two cards

                // Subscription Plan (Right Column)
                Expanded(
                  child: _buildSectionCard(
                    title: 'Subscription Plan',
                    icon: Icons.payments,
                    children: _buildSubscriptionPlanList(),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 2. User Assignments (Below the row)
            _buildSectionCard(
              title: 'User Assignments',
              icon: Icons.people,
              children: _buildUserAssignmentsList(),
            ),
            const SizedBox(height: 24),

            // Submission Button
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // TODO: Implement submission logic
                  controller.isProcessing.value = true;
                  Get.snackbar('Success', 'Data ready for submission!',
                      snackPosition: SnackPosition.BOTTOM);
                },
                icon: Icon(Icons.lock),
                label: const Text('Proceed'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 40),
            /// QR PAYMENT
            Center(
              child: Column(
                children: [
                  Text(
                    "Scan QR to Pay",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  SizedBox(height: 20),
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: controller.upiLink.value.isEmpty
                        ? AppLoader()
                        : QrImageView(
                      data: controller
                          .upiLink
                          .value, // 👈 UPI deeplink
                      version: QrVersions.auto,
                      size: 220.0,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    "UPI ID: merchant@upi",
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            /// QR PAYMENT Center( child: Column( children: [ Text( "Scan QR to Pay", style: TextStyle( fontWeight: FontWeight.bold, fontSize: 16.sp, ), ), SizedBox(height: 20.h), Container( padding: EdgeInsets.all(10), decoration: BoxDecoration( border: Border.all(color: Colors.grey.shade300), borderRadius: BorderRadius.circular(12), ), child: controller.upiLink.value.isEmpty ? AppLoader() : QrImageView( data: controller .upiLink .value, // 👈 UPI deeplink version: QrVersions.auto, size: 220.0.sp, ), ), SizedBox(height: 12.h), Text( "UPI ID: merchant@upi", style: TextStyle( color: Colors.grey, fontSize: 12.sp, ), ), ], ), ),
            SizedBox(height: 50,)
          ],
        ),
      ),
    );
  }

  // --- Widget Builders for Sections (Extracted for better readability) ---

  List<Widget> _buildWarehouseDetailsList() {
    return [
      _buildDetailRow('Warehouse Name', controller.warehouseDetailsController.warehouseDetails.value.warehouseName),
      _buildDetailRow('Warehouse Code', controller.warehouseDetailsController.warehouseDetails.value.warehouseCode),
      _buildDetailRow('Warehouse Type', controller.warehouseDetailsController.warehouseDetails.value.warehouseType),
      _buildDetailRow('Capacity (SQFT)', controller.warehouseDetailsController.warehouseDetails.value.capacity),
      _buildDetailRow('Operational Hours', controller.warehouseDetailsController.warehouseDetails.value.operationalHours),
      _buildDetailRow('Product Categories', controller.warehouseDetailsController.warehouseDetails.value.productCategories),
      _buildDetailRow('Contact (Display)', controller.warehouseDetailsController.warehouseDetails.value.contactNumberDisplay),
      _buildDetailRow('Contact (Verified)', controller.warehouseDetailsController.warehouseDetails.value.contactNumberVerified),
      _buildDetailRow('GST Number', controller.warehouseDetailsController.warehouseDetails.value.gstNumber),
      _buildDetailRow('PAN Number', controller.warehouseDetailsController.warehouseDetails.value.panNumber),
      // Address Grouping
      const Divider(height: 20, thickness: 0.5),
      _buildDetailRow('Address', controller.warehouseDetailsController.warehouseDetails.value.address, wrapValue: true),
      _buildDetailRow('City', controller.warehouseDetailsController.warehouseDetails.value.city),
      _buildDetailRow('State', controller.warehouseDetailsController.warehouseDetails.value.state),
      _buildDetailRow('Country', controller.warehouseDetailsController.warehouseDetails.value.country),
      _buildDetailRow('Pin Code', controller.warehouseDetailsController.warehouseDetails.value.pinCode),
      // Documents Grouping
      const Divider(height: 20, thickness: 0.5),
      _buildDocumentRow('Product List File', controller.warehouseDetailsController.warehouseDetails.value.productListFilePath),
      _buildDocumentRow('Company PAN File', controller.warehouseDetailsController.warehouseDetails.value.companyPANFilePath),
      _buildDocumentRow('Company GST File', controller.warehouseDetailsController.warehouseDetails.value.companyGSTFilePath),
      _buildDocumentRow('Logo File', controller.warehouseDetailsController.warehouseDetails.value.logoFilePath),
    ];
  }

  List<Widget> _buildSubscriptionPlanList() {
    return [
      _buildDetailRow('Subscription Type', controller.subscriptionPlanController.subscriptionPlan.value.planName),
      _buildDetailRow('Billing Cycle', controller.subscriptionPlanController.subscriptionPlan.value.billingCycle),
      _buildDetailRow(
        'Price',
        '\$${controller.subscriptionPlanController.subscriptionPlan.value.price.toStringAsFixed(2)}',
        isCurrency: true,
      ),
      _buildDetailRow('Number Of Users', controller.subscriptionPlanController.subscriptionPlan.value.allowedUserRoles.toString()),
      // _buildDetailRow('Additional User', controller.subscriptionPlanController.subscriptionPlan.value..toString()),
      _buildDetailRow('Promocode', controller.subscriptionPlanController.subscriptionPlan.value.promocode),
      const Divider(height: 20, thickness: 0.5),
      _buildDetailRow(
        'Start Date',
        controller.subscriptionPlanController.subscriptionPlan.value.startDate != null
            ? DateFormat('dd MMMM yyyy').format(controller.subscriptionPlanController.subscriptionPlan.value.startDate!)
            : 'Not set',
      ),
      _buildDetailRow(
        'End Date',
        controller.subscriptionPlanController.subscriptionPlan.value.endDate != null
            ? DateFormat('dd MMMM yyyy').format(controller.subscriptionPlanController.subscriptionPlan.value.endDate!)
            : 'Not set',
      ),
    ];
  }

  List<Widget> _buildUserAssignmentsList() {
    return [
      if (controller.userAssignmentController.userAssignments.isEmpty)
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Text(
            'No users assigned.',
            style: TextStyle(fontStyle: FontStyle.italic, color: Colors.grey[500]),
          ),
        )
      else
        Wrap( // Use Wrap for a responsive flow of user cards
          spacing: 15.0, // horizontal spacing
          runSpacing: 15.0, // vertical spacing
          children: controller.userAssignmentController.userAssignments.asMap().entries.map((entry) {
            int idx = entry.key;
            UserAssignmentModel user = entry.value;
            // Wrap in SizedBox to give the user card a max width for multi-column layout
            return SizedBox(
                width: 300,
                child: _buildUserAssignmentCard(idx + 1, user)
            );
          }).toList(),
        ),
    ];
  }

  // --- Shared Helper Methods (Kept from previous version) ---

  Widget _buildSectionCard({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: cardColor,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.black, size: 24),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
            const Divider(height: 25, thickness: 1),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value, {bool wrapValue = false, bool isCurrency = false}) {
    String displayValue = value != null && value.isNotEmpty ? value : 'N/A';
    if (displayValue == 'N/A') {
      displayValue = 'Not provided';
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
      child: Row(
        crossAxisAlignment: wrapValue ? CrossAxisAlignment.start : CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Text(
              displayValue,
              style: TextStyle(
                fontSize: 15,
                color: isCurrency ? accentColor : Colors.black87,
                fontWeight: isCurrency ? FontWeight.bold : FontWeight.normal,
              ),
              maxLines: wrapValue ? null : 2,
              overflow: wrapValue ? TextOverflow.clip : TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDocumentRow(String label, String? filePath) {
    bool isUploaded = filePath != null && filePath.isNotEmpty;
    String fileName = isUploaded ? filePath.split('/').last : 'Not uploaded';

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 0.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 160,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            child: Row(
              children: [
                Icon(
                  isUploaded ? Icons.check_circle : Icons.upload_file,
                  color: isUploaded ? Colors.green : Colors.orange,
                  size: 18,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    fileName,
                    style: TextStyle(
                      fontSize: 15,
                      fontStyle: isUploaded ? FontStyle.normal : FontStyle.italic,
                      color: isUploaded ? Colors.black87 : Colors.grey,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserAssignmentCard(int index, UserAssignmentModel user) {
    return Container(
      // Removed bottom margin since Wrap handles spacing
      decoration: BoxDecoration(
        color: primaryColor.withValues(alpha: 13),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: primaryColor.withValues(alpha: 51), width: 1),
      ),
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User $index',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
                color: primaryColor,
              ),
            ),
            const Divider(height: 10, thickness: 0.5),
            _buildDetailRow('Name', user.userName),
            _buildDetailRow('Phone', user.phoneNumber),
            _buildDetailRow('Type', user.userType),
          ],
        ),
      ),
    );
  }
}