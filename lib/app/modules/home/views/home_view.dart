import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/modules/home/views/scores_view.dart';
import 'package:evaluation/app/modules/home/views/start_quiz_view.dart';
import 'package:evaluation/app/modules/home/views/student_setting_view.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../controllers/home_controller.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: GetBuilder(
        init: Get.find<HomeController>(),
        builder: (_) => (controller.currentIndex == 0)
            ? ScoresView()
            : (controller.currentIndex == 1)
                ? StartQuizView()
                : StudentSettingView(),
      ),
      bottomNavigationBar: GetBuilder(
        init: Get.find<HomeController>(),
        builder: (_) => SalomonBottomBar(
          itemPadding: EdgeInsets.all(20),
          currentIndex: controller.currentIndex,
          onTap: controller.updateIndex,
          duration: Duration(
            seconds: 1,
          ),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.home),
              title: Text("Home"),
              selectedColor: kOrangeColor,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.quiz),
              title: Text("Start Quiz"),
              selectedColor: kOrangeColor,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.settings),
              title: Text("Setting"),
              selectedColor: kOrangeColor,
            ),
          ],
        ),
      ),
    );
  }
}
