import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TeacherTestViewController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }

  deleteTest(String id, BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    try {
      await FirebaseFirestore.instance.collection('quizes').doc(id).delete();
      Get.back();
      Get.back();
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
  void onReady() {
    super.onReady();
  }

  @override
  void onClose() {}
}
