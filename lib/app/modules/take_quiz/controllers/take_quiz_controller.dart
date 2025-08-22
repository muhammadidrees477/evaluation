import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TakeQuizController extends GetxController {
  DocumentSnapshot<Map<String, dynamic>>? data;
  late String id;

  late TextEditingController ans1;
  late TextEditingController ans2;
  late TextEditingController ans3;
  late TextEditingController ans4;
  late TextEditingController ans5;

  int marks = 0;

  Map<String, dynamic> result = {};

  @override
  void onInit() {
    ans1 = TextEditingController();
    ans2 = TextEditingController();
    ans3 = TextEditingController();
    ans4 = TextEditingController();
    ans5 = TextEditingController();

    id = Get.arguments[0];

    print(id);
    super.onInit();
  }

  @override
  void onReady() async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );

    data = await FirebaseFirestore.instance.collection('quizes').doc(id).get();
    update();
    Get.back();
    super.onReady();
  }

  submitQuiz(BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: true,
    );
    if (ans1.text == data!.data()!['test'][0]['answer']) {
      marks++;
    }
    if (ans2.text == data!.data()!['test'][1]['answer']) {
      marks++;
    }
    if (ans3.text == data!.data()!['test'][2]['answer']) {
      marks++;
    }
    if (ans4.text == data!.data()!['test'][3]['answer']) {
      marks++;
    }
    if (ans5.text == data!.data()!['test'][4]['answer']) {
      marks++;
    }
    var status = 'failed';
    if (marks >= int.parse(data!.data()!['passingMarks'])) {
      status = 'Passed';
    }
    result = {
      'staus': status,
      'marks': marks,
      'studentName': FirebaseAuth.instance.currentUser!.displayName,
      'passingMarks': data!.data()!['passingMarks'],
      'quiz': data!.id,
      'course': data!.data()!['course'],
      'studentId': FirebaseAuth.instance.currentUser!.uid,
    };

    try {
      await FirebaseFirestore.instance.collection('results').add(result);
      Get.back();
      Get.offAllNamed(Routes.HOME);
      update();
    } catch (error) {
      Get.back();
      ScaffoldMessenger.of(context).showSnackBar(
        customSnackBar(
          content: 'Something Went Wrong! Try Again.',
        ),
      );
    }
    Get.back();
  }

  @override
  void onClose() {
    ans1.dispose();
    ans2.dispose();
    ans3.dispose();
    ans4.dispose();
    ans5.dispose();
  }
}
