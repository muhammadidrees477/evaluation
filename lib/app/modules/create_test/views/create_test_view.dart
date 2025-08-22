import 'package:dots_indicator/dots_indicator.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:evaluation/app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/create_test_controller.dart';

class CreateTestView extends GetView<CreateTestController> {
  final String subject = Get.arguments[0];
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Form(
          key: _formKey,
          child: GetBuilder(
              init: Get.find<CreateTestController>(),
              builder: (_) => (controller.questionIndex < 5)
                  ? SingleChildScrollView(
                      child: Column(
                        children: [
                          CustomTextField(
                            label: 'Question',
                            controller: controller.question,
                            keyboardType: TextInputType.name,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'Please fill the question';
                              }
                            },
                          ),
                          CustomTextField(
                            label: 'Option 1',
                            controller: controller.option1,
                            keyboardType: TextInputType.name,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'Please fill the option';
                              }
                            },
                          ),
                          CustomTextField(
                            label: 'Option 2',
                            controller: controller.option2,
                            keyboardType: TextInputType.name,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'Please fill the option';
                              }
                            },
                          ),
                          CustomTextField(
                            label: 'Option 3',
                            controller: controller.option3,
                            keyboardType: TextInputType.name,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'Please fill the option';
                              }
                            },
                          ),
                          CustomTextField(
                            label: 'Option 4',
                            controller: controller.option4,
                            keyboardType: TextInputType.name,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty) {
                                return 'Please fill the option';
                              }
                            },
                          ),
                          CustomTextField(
                            label: 'Correct Answer',
                            controller: controller.correctAnswer,
                            keyboardType: TextInputType.number,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty ||
                                  int.parse(val) > 4 ||
                                  int.parse(val) < 1 ||
                                  !val.isNumericOnly) {
                                return 'Please fill the answer between 1 and 4';
                              }
                            },
                          ),
                          DotsIndicator(
                            dotsCount: 6,
                            position: int.parse(
                              controller.questionIndex.toString(),
                            ),
                            decorator: DotsDecorator(
                              color: kBlackColor, // Inactive color
                              activeColor: kOrangeColor,
                            ),
                          ),
                          SizedBox(
                            height: Get.height * 0.08,
                          ),
                          CustomCircularButton(
                            width: Get.width * 0.85,
                            height: Get.height * 0.06,
                            text: 'Continue',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                if (controller.questionIndex < 5) {
                                  controller.addQuestionToTest();
                                }
                              }
                            },
                            color: kBlackColor,
                            isCircular: true,
                          ),
                        ],
                      ),
                    )
                  : SingleChildScrollView(
                      child: Column(
                        children: [
                          CustomTextField(
                            label: 'Passing Marks',
                            controller: controller.passingMark,
                            keyboardType: TextInputType.number,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty ||
                                  int.parse(val) > 5 ||
                                  int.parse(val) < 1 ||
                                  !val.isNumericOnly) {
                                return 'Please fill the answer between 1 and 5';
                              }
                            },
                          ),
                          CustomTextField(
                            label: 'Pin',
                            controller: controller.pin,
                            keyboardType: TextInputType.number,
                            errorColor: kOrangeColor,
                            validator: (val) {
                              if (val!.isEmpty || val.length < 6) {
                                return 'Please Enter pin of length 6';
                              }
                            },
                          ),
                          DotsIndicator(
                            dotsCount: 6,
                            position: int.parse(
                              controller.questionIndex.toString(),
                            ),
                            decorator: DotsDecorator(
                              color: kBlackColor, // Inactive color
                              activeColor: kOrangeColor,
                            ),
                          ),
                          SizedBox(
                            height: Get.height * 0.08,
                          ),
                          CustomCircularButton(
                            width: Get.width * 0.85,
                            height: Get.height * 0.06,
                            text: 'Continue',
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                controller.uploadTest(subject, context);
                              }
                            },
                            color: kBlackColor,
                            isCircular: true,
                          ),
                        ],
                      ),
                    )),
        ),
      ),
    );
  }
}
