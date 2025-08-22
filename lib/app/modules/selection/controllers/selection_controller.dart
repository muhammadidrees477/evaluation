import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SelectionController extends GetxController {
  @override
  void onInit() {
    super.onInit();
  }

  @override
  void onReady() {
    super.onReady();
  }

  updateTeacher(BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    try {
      await FirebaseFirestore.instance.collection('users').add({
        'id': FirebaseAuth.instance.currentUser!.uid,
        'type': 'Teacher',
      });
      Get.back();
      Get.offAllNamed(Routes.THOME);
    } catch (error) {
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(
        customSnackBar(
          content: 'Something Went Wrong! Try Again.',
        ),
      );
    }
  }

  updateStudent(BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    try {
      await FirebaseFirestore.instance.collection('users').add({
        'id': FirebaseAuth.instance.currentUser!.uid,
        'type': 'Student',
      });
      Get.back();
      Get.offAllNamed(Routes.HOME);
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
  void onClose() {}
}
