import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:warehouse_panel/app/modules/login_page/controllers/login_page_controller.dart';
import 'package:flutter/foundation.dart';
import 'app/routes/app_pages.dart';
import 'dart:io';
// import 'package:google_fonts/google_fonts.dart';

Future<void> main() async {
  await dotenv.load(fileName: "assets/.env");
  Get.lazyPut(() => LoginPageController());
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Size getDesignSize(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    if (kIsWeb || Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      return const Size(1920, 1080); // Desktop / Web base
    } else if (width > 600) {
      return const Size(1024, 768); // Tablet base
    } else {
      return const Size(360, 800); // Mobile base
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (ctx, constraints) {
        final designSize = getDesignSize(ctx);
        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (_, child) {
            return GetMaterialApp(
              title: 'Warehouse Dashboard',
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                // Define the default font family for the entire app
                // textTheme: GoogleFonts.interTextTheme(
                //   Theme.of(context).textTheme,
                // ),
                primarySwatch: Colors.blue,
                visualDensity: VisualDensity.adaptivePlatformDensity,
                appBarTheme: const AppBarTheme(
                  backgroundColor: Colors.white,
                  elevation: 0,
                  iconTheme: IconThemeData(color: Colors.black),
                  titleTextStyle: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                scaffoldBackgroundColor: const Color(
                  0xFFF5F6F8,
                ), // Light grey background
              ),
              initialRoute: AppPages.INITIAL,
              getPages: AppPages.routes,
            );
          },
        );
      },
    );
  }
}
