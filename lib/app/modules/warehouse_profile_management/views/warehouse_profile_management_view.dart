import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/warehouse_profile_management/views/subscription_plan_screen.dart';

import '../controllers/warehouse_profile_management_controller.dart';
import '../warehouse_model.dart';

class WarehouseProfileManagementView
    extends GetView<WarehouseProfileManagementController> {
  const WarehouseProfileManagementView({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Warehouse Profile',style: TextStyle(fontSize: 35.sp),),
        leading: IconButton(
          icon: Icon(Icons.arrow_back,size: 30.sp,),
          onPressed: () {
            Get.back(); // Navigate back using GetX
            // Or Navigator.pop(context); if not using GetX
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.refresh,size: 30.sp,),
            onPressed: controller.fetchWarehouseProfile,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.warehouse.value == null) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.errorMessage.value.isNotEmpty) {
          return Center(child: Text(controller.errorMessage.value));
        }

        final warehouse = controller.warehouse.value;
        if (warehouse == null) {
          return const Center(child: Text('No warehouse data available'));
        }

        return SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 30.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildProfileHeader(warehouse),
              const SizedBox(height: 24),
              _buildWarehouseDetails(warehouse),
              const SizedBox(height: 24),
              _buildSubscriptionCard(warehouse),
              const SizedBox(height: 24),
              _buildUsersList(warehouse.users),
            ],
          ),
        );
      }),
    );
  }
}

Widget _buildProfileHeader(Warehouse warehouse) {
  return Card(
    color: Colors.white,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 40.h),
      child: Row(
        children: [
          CircleAvatar(
            radius: 70.r,
            backgroundColor: Colors.orange,
            // backgroundImage:
            //     warehouse.logoUrl.isNotEmpty
            //         ? NetworkImage(warehouse.logoUrl)
            //         : null,
            child: Icon(Icons.holiday_village_outlined, size: 80.sp,color: Colors.black,)
                // warehouse.logoUrl.isEmpty
                //     ? const Icon(Icons.warehouse, size: 40)
                //     : null,
          ),
          SizedBox(width: 25.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                warehouse.warehouseName,
                style: TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold),
              ),
              // Text(
              //   warehouse.warehouseCode,
              //   style: TextStyle(fontSize: 16, color: Colors.grey[600]),
              // ),
              Text(
                '${warehouse.city}, ${warehouse.state}',
                style: TextStyle(fontSize: 22.sp, color: Colors.grey[600]),
              ),
            ],
          ),
        ],
      ),
    ),
  );
}

Widget _buildWarehouseDetails(Warehouse warehouse) {
  // Helper list to collect all detail widgets
  final List<Widget> details = [
    // 1st Row: Address and Capacity
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
            Icons.location_on_outlined,
            'Address',
            warehouse.address
        ),
        _buildDetailRow(
            Icons.square_outlined,
            'Capacity',
            '${warehouse.capacity} SQFT'
        ),
      ],
    ),

    // 2nd Row: Type and Operational Hours
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
            Icons.category_outlined, // Changed icon for 'Type'
            'Type',
            warehouse.warehouseType
        ),
        _buildDetailRow(
            Icons.access_time, // Changed icon for 'Operational Hours'
            'Operational Hours',
            warehouse.operationalHours
        ),
      ],
    ),

    // 3rd Row: Contact and GST Number (if present)
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
            Icons.phone,
            'Contact',
            warehouse.contactNumberDisplay
        ),
        // Conditionally show GST or an empty placeholder to maintain two columns
        if (warehouse.gstNumber.isNotEmpty)
          _buildDetailRow(
              Icons.receipt_long_outlined,
              'GST Number',
              warehouse.gstNumber
          )
        else
        // Use an empty SizedBox wrapped in Expanded as a placeholder
        // to keep the first column full width if the second is empty.
        // This ensures the layout is predictable.
          const Expanded(child: SizedBox.shrink()),
      ],
    ),

    // 4th Row: PAN Number (if present) - takes up full width or pairs with a blank
    if (warehouse.panNumber.isNotEmpty)
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow(
              Icons.receipt_long_outlined,
              'PAN Number',
              warehouse.panNumber
          ),
          // Placeholder for the second column
          const Expanded(child: SizedBox.shrink()),
        ],
      ),
  ];

  return Card(
    color: Colors.white,
    child: Padding(
      // Keep original padding
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Warehouse Details',
            style: TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold),
          ),
          Divider(height: 24.h), // Added height for better spacing
          ...details, // Spread the list of detail Rows
        ],
      ),
    ),
  );
}

Widget _buildDetailRow(IconData icon, String label, String value) {
  return Expanded(
    child: Padding(
      // A little more vertical padding for separation,
      // and horizontal padding for general spacing.
      padding: EdgeInsets.symmetric(vertical: 20.h, horizontal: 20.w),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Icon Container (Similar to the purple box in the image)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            // Light background color for the icon area
            decoration: BoxDecoration(
              color: Color(0xFFFAC157), // Use a very light blue for the background
              borderRadius: BorderRadius.circular(12.r),
            ),
            child: Icon(
              icon,
              // Deep purple color for the icon itself
              color: Colors.black,
              size: 30.sp,
            ),
          ),
          // Add horizontal space between the icon and the text
          SizedBox(width: 25.w),

          // 2. Text Content (Label/Title and Value/Detail)
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // The 'Address' (Label) text
                Text(
                  label,
                  style: TextStyle(
                    // Style: Lighter color and normal weight for the title
                    color: Colors.grey.shade600,
                    fontSize: 22.sp,
                  ),
                ),
                // The '123 Industrial Park, Sector 5' (Value) text
                SizedBox(height: 10.h),
                Text(
                  value,
                  style: TextStyle(
                    // Style: Dark, bold, and slightly larger for the main detail
                    fontWeight: FontWeight.bold,
                    fontSize: 22.sp,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget _buildSubscriptionCard(Warehouse warehouse) {
  final subscription = warehouse.subscriptionPlan;

  // Helper list to collect all detail widgets
  final List<Widget> details = [
    // 1st Row: Current Plan & Status
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
          Icons.queue_play_next,
          'Current Plan',
          subscription.planName.toUpperCase(),
        ),
        _buildDetailRow(
          Icons.shopping_cart,
          'Status',
          subscription.status.toUpperCase(),
        ),
      ],
    ),

    // 2nd Row: Price & Billing Cycle
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
          Icons.monetization_on_outlined,
          'Price',
          '₹${subscription.price.toStringAsFixed(2)}',
        ),
        _buildDetailRow(
          Icons.cyclone,
          'Billing Cycle',
          subscription.billingCycle,
        ),
      ],
    ),

    // 4th Row: Max Users & Max Orders
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
          Icons.person_outline,
          'Max Users',
          subscription.maxUsers.toString(),
        ),
        _buildDetailRow(
          Icons.shopping_bag_outlined,
          'Max Orders',
          subscription.maxOrders == 999999
              ? 'Unlimited'
              : subscription.maxOrders.toString(),
        ),
      ],
    ),

    // 3rd Row: Started On & Renew Date (if present)
    Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildDetailRow(
          Icons.date_range,
          'Started On',
          '${subscription.startDate.day}/${subscription.startDate.month}/${subscription.startDate.year}',
        ),
        if (subscription.endDate != null)
          _buildDetailRow(
            Icons.autorenew_outlined,
            'Renews On',
            '${subscription.endDate!.day}/${subscription.endDate!.month}/${subscription.endDate!.year}',
          )
        else
          const Expanded(child: SizedBox.shrink()),
      ],
    ),

    // 5th Row: Features list (full width)
    Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 20.h),
        Text(
          'Features:',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 28.sp),
        ),
        SizedBox(height: 12.h),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: subscription.features
              .map(
                (feature) => Chip(
              label: Text(
                feature,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22.sp,
                ),
              ),
              backgroundColor: Colors.orange,
              shape: RoundedRectangleBorder(
                side: const BorderSide(color: Colors.black, width: 1),
              ),
            ),
          )
              .toList(),
        ),
        SizedBox(height: 30.h),
      ],
    ),
  ];

  return Card(
    color: Colors.white,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row with "Change Plan" button
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Subscription Details',
                style: TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFF8307),
                  padding: EdgeInsets.symmetric(horizontal: 25.w, vertical: 20.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
                onPressed: () => Get.to(() => SubscriptionPlansScreen()),
                child: Text('Change Plan',style: TextStyle(
                  color: Colors.white,
                  fontSize: 22.sp,
                ),),
              ),
            ],
          ),
          const Divider(height: 24),
          ...details, // Spread all structured detail rows
        ],
      ),
    ),
  );
}

Widget _buildUsersList(List<WarehouseUser> users) {
  return Card(
    color: Colors.white,
    child: Padding(
      padding: EdgeInsets.symmetric(horizontal: 30.w, vertical: 40.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Assigned Users',
            style: TextStyle(fontSize: 30.sp, fontWeight: FontWeight.bold),
          ),
          const Divider(),
          ...users
              .map(
                (user) => ListTile(
                  leading: CircleAvatar(child: Text(user.userName[0])),
                  title: Text(user.userName,style: TextStyle(fontSize: 22.sp),),
                  subtitle: Text('${user.role} • ${user.userType}',style: TextStyle(fontSize: 20.sp),),
                  trailing: Text(user.phoneNumber,style: TextStyle(fontSize: 20.sp),),
                ),
              )
              ,
        ],
      ),
    ),
  );
}
