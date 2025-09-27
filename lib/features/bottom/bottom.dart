import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:student/features/bottom/bottom.contoller.dart';

class BottomScreen extends StatelessWidget {
  BottomScreen({super.key});

  final BottomController bottomController = Get.put(BottomController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Obx(
        () => BottomNavigationBar(
          currentIndex: bottomController.index.value,
          onTap: (val) {
            bottomController.changeIndex(val);
          },
          showUnselectedLabels: true,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.black45,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),

            BottomNavigationBarItem(
              icon: Icon(Icons.live_tv),
              label: "Booking Event",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
          ],
        ),
      ),
      body: Obx(() => bottomController.pages[bottomController.index.value]),
    );
  }
}
