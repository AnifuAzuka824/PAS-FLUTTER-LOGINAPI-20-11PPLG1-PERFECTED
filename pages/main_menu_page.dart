import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/main_menu_controller.dart';
import '../widgets/nav_drawer.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final MainMenuController controller = Get.put(MainMenuController());

  @override
  Widget build(BuildContext context) {
    return Obx(
      () => Scaffold(
        backgroundColor: const Color(0xFFF7F3EC),
        drawer: const NavDrawer(),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1F1B16),
          foregroundColor: Colors.white,
          elevation: 0,
          titleSpacing: 0,
          leading: Builder(
            builder: (context) => IconButton(
              tooltip: 'Menu navigasi',
              icon: const Icon(Icons.more_vert),
              onPressed: () => Scaffold.of(context).openDrawer(),
            ),
          ),
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Dapur Nusantara',
                style: TextStyle(fontSize: 12, color: Color(0xFFC9BFB2)),
              ),
              const SizedBox(height: 2),
              Text(
                controller.pageTitle,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        body: IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.listPages,
        ),
      ),
    );
  }
}
