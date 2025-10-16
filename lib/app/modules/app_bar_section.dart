import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AppBarSection extends StatelessWidget implements PreferredSizeWidget {
  const AppBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Good Morning, Ravi!',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(
            'Role: Warehouse Admin',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.notifications),
          onPressed: () {},
        ),
        Padding(
          padding: EdgeInsets.only(right: 20.0,left: 10),
          child: InkWell(
            onTap: (){
              Get.toNamed('/warehouse-profile-management');
            },
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.red,
              child: Text('R',style: TextStyle(color: Colors.white)),
            ),
          ),
        ),
      ],

    );
  }
  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
