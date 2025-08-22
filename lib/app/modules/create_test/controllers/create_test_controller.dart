import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CreateTestController extends GetxController {
  List<Map> test = [];

  int questionIndex = 0;

  late TextEditingController question;
  late TextEditingController option1;
  late TextEditingController option2;
  late TextEditingController option3;
  late TextEditingController option4;
  late TextEditingController pin;
  late TextEditingController passingMark;
  late TextEditingController correctAnswer;

  @override
  void onInit() {
    super.onInit();
    question = TextEditingController();
    option1 = TextEditingController();
    option2 = TextEditingController();
    option3 = TextEditingController();
    option4 = TextEditingController();
    correctAnswer = TextEditingController();
    pin = TextEditingController();
    passingMark = TextEditingController();
  }

  updateQuestionIndex() {
    questionIndex += 1;
    update();
  }

  addQuestionToTest() {
    Get.dialog(kCircularIndicatorCenter, barrierDismissible: true);
    test.add({
      'question': question.text,
      'option1': option1.text,
      'option2': option2.text,
      'option3': option3.text,
      'option4': option4.text,
      'answer': correctAnswer.text,
    });
    question.text = '';
    option1.text = '';
    option2.text = '';
    option3.text = '';
    option4.text = '';
    correctAnswer.text = '';
    updateQuestionIndex();
    Get.back();
    print(test);
  }

  uploadTest(String subject, BuildContext context) async {
    Get.dialog(
      kCircularIndicatorCenter,
      barrierDismissible: false,
    );
    try {
      await FirebaseFirestore.instance.collection('quizes').add({
        'id': FirebaseAuth.instance.currentUser!.uid,
        'course': subject,
        'passingMarks': passingMark.text,
        'pin': pin.text,
        'test': test,
      });
      Get.back();
      Get.back();
      Get.back();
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
  void onClose() {
    question.dispose();
    option1.dispose();
    option2.dispose();
    option3.dispose();
    option4.dispose();
    pin.dispose();
    passingMark.dispose();
    correctAnswer.dispose();
  }
}
