import 'package:auto_size_text/auto_size_text.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/selection_controller.dart';

class SelectionView extends GetView<SelectionController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOrangeColor,
      body: Center(
        child: Column(
          children: [
            SizedBox(
              height: Get.height * 0.2,
            ),
            Image(
              image: AssetImage(
                'assets/images/8.png',
              ),
              width: Get.width * 0.3,
              height: Get.height * 0.15,
              // fit: BoxFit.contain,
              fit: BoxFit.cover,
            ),
            SizedBox(
              height: Get.height * 0.02,
            ),
            AutoSizeText(
              'Are you a ',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: kWhiteColor,
                fontSize: 24,
              ),
            ),
            SizedBox(
              height: Get.height * 0.02,
            ),
            CustomCircularButton(
              width: Get.width * 0.7,
              height: Get.height * 0.1,
              text: 'Teacher',
              onPressed: () {
                controller.updateTeacher(context);
              },
              color: kWhiteColor,
              textColor: kBlackColor,
              isCircular: false,
            ),
            SizedBox(
              height: Get.height * 0.04,
            ),
            CustomCircularButton(
              width: Get.width * 0.7,
              height: Get.height * 0.1,
              text: 'Student',
              onPressed: () {
                controller.updateStudent(context);
              },
              color: kWhiteColor,
              textColor: kBlackColor,
              isCircular: false,
            ),
          ],
        ),
      ),
    );
  }
}
