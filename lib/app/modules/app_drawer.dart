import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            // decoration: BoxDecoration(color: Colors.white),
            child: Image(image: AssetImage('images/logo.png'))
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('Home'),
            onTap: () {
              Get.toNamed('/home');
            },
          ),
          ListTile(
            leading: const Icon(Icons.analytics),
            title: const Text('Analytics'),
            onTap: () {
              Get.toNamed('/analytics-overview');
            },
          ),
          ListTile(
            leading: const Icon(Icons.note_add_sharp),
            title: const Text('Reports'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.shopping_cart_outlined),
            title: const Text('Order Management'),
            onTap: (){
              Get.toNamed('/order-management');
            },
          ),
          ListTile(
            leading: const Icon(Icons.local_offer),
            title: const Text('Promotional Offers'),
            onTap: () {
              Get.toNamed('/promotional-management');
            },
          ),
          ListTile(
            leading: const Icon(Icons.supervised_user_circle),
            title: const Text('User Role Management'),
            onTap: () {
              Get.toNamed('/user-role-management');
            },
          ),
          ListTile(
            leading: const Icon(Icons.production_quantity_limits),
            title: const Text('Product Management'),
            onTap: () {
              Get.toNamed('/product-management');
            },
          ),
          ListTile(
            leading: const Icon(Icons.car_rental),
            title: const Text('Vehicle Management'),
            onTap: (){
              Get.toNamed('/vehicle-management');
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout,color: Colors.red,),
            title: const Text('Logout',style: TextStyle(color: Colors.red),),
            onTap: (){},
          )
        ],
      ),
    );
  }
}
