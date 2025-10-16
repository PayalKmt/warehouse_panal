import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/landing_page_controller.dart';
import 'package:pretty_animated_text/pretty_animated_text.dart';
import 'folded_corner_painter.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LandingPageView extends GetView<LandingPageController> {
  const LandingPageView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildTopNavBar(),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // The hero section with image and text
            _buildHeroSection(controller),
            // The features section
            _buildFeaturesSection(),
            // The call to action section
            _buildCTASection(),
            // The footer
            _buildFooter(),
          ],
        ),
      ),
    );
  }

  AppBar buildTopNavBar() {
    return AppBar(
      automaticallyImplyLeading: false, // removes back button
      backgroundColor: Colors.white, // set background color
      elevation: 0, // flat look
      // titleSpacing: isMobile ? 18.w : 60.w,
      toolbarHeight: 100.w,
      title: Image.asset(
        'images/logo.png',
        width: Get.width * 0.2,
        height: Get.width * 0.08,
      ),
      actions: [
        TextButton(
          onPressed: () {},
          child: Text(
            'Features',
            style: TextStyle(color: Colors.black, fontSize: 28.sp),
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'Pricing',
            style: TextStyle(color: Colors.black, fontSize: 28.sp),
          ),
        ),
        TextButton(
          onPressed: () {},
          child: Text(
            'Support',
            style: TextStyle(color: Colors.black, fontSize: 28.sp),
          ),
        ),
        const SizedBox(width: 20),
        ElevatedButton(
          onPressed: () {
            Get.toNamed('/login-page');
          },
          style: ElevatedButton.styleFrom(
            elevation: 0,
            backgroundColor: const Color(0xFFFF8307),
          ),
          child: Text(
            'Login',
            style: TextStyle(color: Colors.white, fontSize: 25.sp),
          ),
        ),
        const SizedBox(width: 20),
      ],
    );
  }

  Widget _buildHeroSection(LandingPageController controller) {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 60.w, horizontal: 50.w),
      child: Flex(
        direction: Axis.horizontal,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left side: Text content
          SizedBox(
            width: Get.width * 0.4,
            child: Padding(
              padding: EdgeInsets.only(bottom: 0.h, right: 50.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  BlurText(
                    text: 'Streamline your Warehouse Operations',
                    duration: const Duration(seconds: 2),
                    type: AnimationType.word,
                    textStyle: TextStyle(
                      fontSize: 50.sp,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 30.h),
                  Text(
                    'Elevate your inventory management with SalesYatra. Our intelligent platform provides the tools to track, manage, and optimize your operations for maximum efficiency and growth. Stay ahead of the competition with real-time insights and reliable performance',
                    textAlign: TextAlign.left,
                    style: TextStyle(fontSize: 25.sp, color: Colors.grey),
                  ),
                  SizedBox(height: 50.h),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          Get.toNamed('/onboard-warehouse');
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8.r),
                          ),
                          backgroundColor: const Color(0xFFFF8307),
                          padding: EdgeInsets.symmetric(
                            horizontal: 30.w,
                            vertical: 20.h,
                          ),
                          minimumSize: Size(100.w, 30.h),
                        ),
                        child: Text(
                          'Get Started',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24.sp,
                          ),
                        ),
                      ),
                      // SizedBox(width: isMobile ? 10.w : 20.w),
                      // OutlinedButton(...), // optional demo button
                    ],
                  ),
                ],
              ),
            ),
          ),
          // SizedBox(height: isMobile ? 30.h : 0, width: isMobile ? 0 : 50.w),
          // Right side: Carousel / Image
          Expanded(
            flex: 2,
            child: SizedBox(
              height: Get.width * 0.35,
              width: Get.width * 0.6,
              child: Column(
                children: [
                  Expanded(
                    child: CarouselSlider(
                      items:
                          controller.images
                              .map(
                                (url) => ClipRRect(
                                  borderRadius: BorderRadius.circular(10.r),
                                  child: Image.network(
                                    url,
                                    fit: BoxFit.cover,
                                    width: double.infinity,
                                  ),
                                ),
                              )
                              .toList(),
                      options: CarouselOptions(
                        enlargeCenterPage: true,
                        viewportFraction: 1,
                        enableInfiniteScroll: false,
                        autoPlay: true,
                        onPageChanged: controller.updateIndex,
                      ),
                      carouselController: controller.carouselController,
                    ),
                  ),
                  SizedBox(height: 10.h),
                  Obx(
                    () => Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        controller.images.length,
                        (index) => GestureDetector(
                          onTap:
                              () => controller.carouselController.animateToPage(
                                index,
                              ),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 300),
                            margin: EdgeInsets.symmetric(horizontal: 4.w),
                            width:
                                controller.currentIndex.value == index
                                    ? 16.w
                                    : 8.w,
                            height: 8.h,
                            decoration: BoxDecoration(
                              color:
                                  controller.currentIndex.value == index
                                      ? Colors.orange
                                      : Colors.grey,
                              borderRadius: BorderRadius.circular(4.r),
                            ),
                          ),
                        ),
                      ),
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

  Widget _buildFeaturesSection() {
    return Container(
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 60.w, horizontal: 50.w),
      child: Column(
        children: [
          Text(
            'Our Core Features',
            style: TextStyle(fontSize: 50.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 20.h),
          Text(
            'SalesYatra isn\'t just software; it\'s your warehouse command center. Explore the features designed to give you complete visibility, control, and insight.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25.sp, color: Colors.grey),
          ),
          SizedBox(height: 60.h),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildFeatureCard(
                icon: Icons.inventory_2_outlined,
                title: 'Inventory Management',
                description:
                    'Gain real-time tracking, automated reordering, and stock level alerts and updates.',
              ),
              _buildFeatureCard(
                icon: Icons.local_shipping_outlined,
                title: 'Shipment Tracking',
                description:
                    'Easily track inbound and outbound delivery notifications, and carrier integration.',
              ),
              _buildFeatureCard(
                icon: Icons.analytics_outlined,
                title: 'Performance Analytics',
                description:
                    'Detailed reports on inventory turns, order fulfillment, and warehouse efficiency.',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    double foldSize = 40.sp; // Size of the folded corner

    return Stack(
      children: [
        // Main card (same as before)
        Container(
          width: Get.width * 0.25,
          height: Get.width * 0.14,
          padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
          decoration: BoxDecoration(
            color: Colors.white,
            // IMPORTANT: The fold is added *on top* of the border radius.
            // For a true fold effect, you might remove the topRight border radius
            // or reduce it, but leaving it as is for minimal changes.
            borderRadius: BorderRadius.only(topRight: Radius.circular(20.r)),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withValues(alpha: 76),
                spreadRadius: 2,
                blurRadius: 5,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 40.sp, color: const Color(0xFFFF8307)),
              SizedBox(height: 15.h),
              Text(
                title,
                style: TextStyle(fontSize: 25.sp, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 15.h),
              Text(
                description,
                style: TextStyle(color: Colors.grey, fontSize: 22.sp),
              ),
            ],
          ),
        ),
        // Folded corner overlay
        Positioned(
          top: 0,
          right: 0,
          child: CustomPaint(
            size: Size(foldSize, foldSize),
            painter: RealisticFoldedCornerPainter(
              // Pass the color for consistency
              foldColor: const Color(0xFFFF8307),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildCTASection() {
    return Container(
      width: double.infinity,
      color: Colors.white,
      padding: EdgeInsets.symmetric(vertical: 60.w, horizontal: 50.w),
      child: Column(
        children: [
          Text(
            'Ready to Optimize Your Warehouse?',
            style: TextStyle(fontSize: 50.sp, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 15.h),
          Text(
            'Join hundreds of businesses thriving with StockPilot. Start your journey towards a smarter, more efficient warehouse today.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 25.sp, color: Colors.grey),
          ),
          SizedBox(height: 30.h),
          ElevatedButton(
            onPressed: () {
              Get.toNamed('/login-page');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFF8307),
              // foregroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 50.w, vertical: 20.h),
            ),
            child: Text(
              'Get Started',
              style: TextStyle(color: Colors.white, fontSize: 30.sp),
            ),
          ),
        ],
      ),
    );
  }

  // --- Footer Widget ---
  Widget _buildFooter() {
    const Color linkColor = Color.fromARGB(255, 107, 85, 151);
    const Color textColor = Colors.grey;

    return Container(
      padding: EdgeInsets.symmetric(vertical: 40.h, horizontal: 50.w),
      color: const Color(0xFFEFEFEF), // Light background
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'SalesYatra',
                    style: TextStyle(
                      fontSize: 25.sp,
                      fontWeight: FontWeight.bold,
                      color: linkColor,
                    ),
                  ),
                  SizedBox(height: 20.h),
                  Text(
                    'Streamlining your warehouse operations.',
                    style: TextStyle(color: textColor, fontSize: 22.sp),
                  ),
                  SizedBox(height: 25.h),
                  Row(
                    children: [
                      IconButton(
                        icon: Icon(
                          Icons.facebook,
                          color: textColor,
                          size: 30.sp,
                        ),
                        onPressed: () {},
                      ),
                      IconButton(
                        icon: Icon(Icons.share, color: textColor, size: 30.sp),
                        onPressed: () {},
                      ), // Example for LinkedIn
                    ],
                  ),
                ],
              ),
              _buildLinkColumn('Company', [
                'About Us',
                'Careers',
                'Blog',
                'Contact',
              ], linkColor),
              _buildLinkColumn('Product', [
                'Features',
                'Pricing',
                'Integrations',
                'Request a Demo',
              ], linkColor),
              _buildLinkColumn('Support', [
                'Help Center',
                'FAQ',
                'Terms',
                'Privacy',
              ], linkColor),
            ],
          ),
          Divider(height: 40.h, thickness: 1, color: Colors.black12),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                '© 2024 SalesYatra. All rights reserved.',
                style: TextStyle(color: textColor, fontSize: 22.sp),
              ),
              Row(
                children: [
                  _buildFooterLink('Terms', linkColor),
                  SizedBox(width: 25.w),
                  _buildFooterLink('Privacy', linkColor),
                  SizedBox(width: 25.w),
                  _buildFooterLink('Sitemap', linkColor),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  // --- Helper Widgets for Footer ---
  Widget _buildLinkColumn(String title, List<String> links, Color linkColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black87,
            fontSize: 25.sp,
          ),
        ),
        SizedBox(height: 20.h),
        ...links.map(
          (link) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () {},
              child: Text(
                link,
                style: TextStyle(color: linkColor, fontSize: 22.sp),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFooterLink(String text, Color linkColor) {
    return InkWell(
      onTap: () {},
      child: Text(text, style: TextStyle(color: linkColor, fontSize: 20.sp)),
    );
  }
}
