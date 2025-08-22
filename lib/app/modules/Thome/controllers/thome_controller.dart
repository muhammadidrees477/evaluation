import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ThomeController extends GetxController {
  int currentIndex = 0;

  // add course
  late TextEditingController courseTitleController;

  @override
  void onInit() {
    super.onInit();
    courseTitleController = TextEditingController();
  }

  updateIndex(int i) {
    print(i);
    currentIndex = i;
    update();
  }

  @override
  void onReady() {
    super.onReady();
  }

  addCourse(BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    print(courseTitleController.text);
    try {
      await FirebaseFirestore.instance.collection('courses').add({
        'id': FirebaseAuth.instance.currentUser!.uid,
        'course': courseTitleController.text,
      });
      Get.back();
      courseTitleController = TextEditingController();
      currentIndex = 0;
      update();
    } catch (error) {
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(
        customSnackBar(
          content: 'Something Went Wrong! Try Again.',
        ),
      );
    }
  }

  @override
  void onClose() {
    courseTitleController.dispose();
  }
}
