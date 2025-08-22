import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/modules/Thome/views/add_course_view.dart';
import 'package:evaluation/app/modules/Thome/views/teacher_setting_view.dart';
import 'package:evaluation/app/modules/Thome/views/view_course_view.dart';
import 'package:evaluation/app/modules/Thome/views/view_test_view.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

import '../controllers/thome_controller.dart';

class ThomeView extends GetView<ThomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kWhiteColor,
      body: GetBuilder(
        init: Get.find<ThomeController>(),
        builder: (_) => (controller.currentIndex == 0)
            ? ViewCourseView()
            : (controller.currentIndex == 1)
                ? AddCourseView()
                : (controller.currentIndex == 2)
                    ? ViewTestView()
                    : TeacherSettingView(),
      ),
      bottomNavigationBar: GetBuilder(
        init: Get.find<ThomeController>(),
        builder: (_) => SalomonBottomBar(
          itemPadding: EdgeInsets.all(20),
          currentIndex: controller.currentIndex,
          onTap: controller.updateIndex,
          duration: Duration(
            seconds: 1,
          ),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.create),
              title: Text("Create Quiz"),
              selectedColor: kOrangeColor,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.add),
              title: Text("Add Course"),
              selectedColor: kOrangeColor,
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.my_library_books),
              title: Text("My Quizes"),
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
