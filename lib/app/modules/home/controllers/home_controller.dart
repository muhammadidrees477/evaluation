import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class HomeController extends GetxController {
  int currentIndex = 0;

  late TextEditingController pinController;

  @override
  void onInit() {
    pinController = TextEditingController();
    super.onInit();
  }

  updateIndex(int i) {
    currentIndex = i;
    update();
  }

  proceedToQuiz(BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    try {
      QuerySnapshot<Map<String, dynamic>> data =
          await FirebaseFirestore.instance
              .collection('quizes')
              .where(
                'pin',
                isEqualTo: pinController.text,
              )
              .limit(1)
              .get();
      if (data.docs.isEmpty) {
        Get.back();
        ScaffoldMessenger.of(context).showSnackBar(
          customSnackBar(
            content: 'Please Enter Valid Pin',
          ),
        );
      } else {
        Get.back();
        Get.offAllNamed(
          Routes.TAKE_QUIZ,
          arguments: [data.docs[0].id],
        );
      }
    } catch (error) {
      print(error);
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
  void onClose() {
    pinController.dispose();
  }
}
