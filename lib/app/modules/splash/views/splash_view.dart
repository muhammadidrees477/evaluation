import 'package:auto_size_text/auto_size_text.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/splash_controller.dart';
//ssvs(w)
class SplashView extends GetView<SplashController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOrangeColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Image(
              image: AssetImage(
                'assets/images/',
              ),
              width: Get.width * 0.3,
              height: Get.height * 0.15,
              // fit: BoxFit.contain,
              fit: BoxFit.cover,
            ),
            SizedBox(
              height: Get.height * 0.05,
            ),
            AutoSizeText(
              'hyoka'.toUpperCase(),
              style: TextStyle(
                fontWeight: FontWeight.w900,
                color: kWhiteColor,
                fontSize: 36,
              ),
            ),
            SizedBox(
              height: Get.height * 0.1,
            ),
            kCircularIndicator,
          ],
        ),
      ),
    );
  }
}
