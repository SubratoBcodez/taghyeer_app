import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../features/products/views/products_screen.dart';
import '../features/posts/views/posts_screen.dart';
import '../features/settings/views/settings_screen.dart';

class HomeWrapper extends StatelessWidget {
  const HomeWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    final RxInt currentIndex = 0.obs;

    final screens = const [
      ProductsScreen(),
      PostsScreen(),
      SettingsScreen(),
    ];

    return Obx(() => Scaffold(
      body: screens[currentIndex.value],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex.value,
        onTap: (i) => currentIndex.value = i,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: 'Products'),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Posts'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Settings'),
        ],
      ),
    ));
  }
}