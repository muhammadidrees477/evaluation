import 'package:auto_size_text/auto_size_text.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class TeacherSettingView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Container(
      width: Get.width,
      color: kOrangeColor,
      child: Column(
        children: [
          SizedBox(
            height: Get.height * 0.1,
          ),
          Image(
            image: AssetImage(
              'assets/images/7.png',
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
            'Welcome! ${FirebaseAuth.instance.currentUser!.displayName}',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: kWhiteColor,
              fontSize: 24,
            ),
          ),
          SizedBox(
            height: Get.height * 0.01,
          ),
          AutoSizeText(
            'You are signed up as a Teacher',
            style: TextStyle(
              fontWeight: FontWeight.w500,
              color: kWhiteColor,
              fontSize: 24,
            ),
          ),
          Spacer(),
          CustomCircularButton(
            width: Get.width * 0.8,
            height: Get.height * 0.06,
            text: 'Logout',
            color: kBlackColor,
            onPressed: () async {
              Get.dialog(
                kCircularIndicatorCenter,
                barrierDismissible: false,
              );
              await FirebaseAuth.instance.signOut();
            },
          ),
          SizedBox(
            height: Get.height * 0.02,
          ),
        ],
      ),
    );
  }
}
