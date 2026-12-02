import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pas_flutter/controllers/main_menu_controller.dart';

class MainMenuPage extends StatelessWidget {
  MainMenuPage({super.key});

  final mainMenuController = Get.put(MainMenuController());

  @override
  Widget build(BuildContext context) {
    return Obx(() => Scaffold(
        appBar: AppBar(
        backgroundColor: Color(0xFFF2F2F2),
        title: const Text(''),
      ),
      body: IndexedStack(
        index: mainMenuController.selectedIndex.value, 
        children: mainMenuController.listPages,
      ),
      drawer: Drawer(
        backgroundColor: Color(0xFFF2F2F2),
        width: 350,
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Color(0xFFF2F2F2),
              ),
            
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,  
                  children: [
                    Icon(
                      Icons.grid_view_rounded,
                      color: Color(0xFF0F766E),
                      size: 60,
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Menu',
                      style: TextStyle(
                        color: Color(0xFF0F766E),
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
            ),
            const SizedBox(height: 17),
            ListTile(
              leading: const Icon(Icons.home_filled, size: 28),
              title: const Text(
                "Home",
                style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                ),
              ),
              selected: mainMenuController.selectedIndex.value == 0,
              selectedColor:  Color(0xFF0F766E),
              onTap: () {
                mainMenuController.changePage(0);
                Get.back();
              },
            ),
            ListTile(
              leading: const Icon(Icons.sports_soccer_rounded, size: 28,),
              title: const Text("Feat", style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                ),),
              selected: mainMenuController.selectedIndex.value == 1,
              selectedColor:  Color(0xFF0F766E),
              onTap: () {
                mainMenuController.changePage(1);
                Get.back(); 
              },
            ),
            ListTile(
              leading: const Icon(Icons.person_rounded, size: 28,),
              title: const Text("Profile", style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w500,
                ),),
              selected: mainMenuController.selectedIndex.value == 2,
              selectedColor:  Color(0xFF0F766E),
              onTap: () {
                mainMenuController.changePage(2);
                Get.back(); 
              },
            ),
          ],
        ),
      ),
    ));
  }
}