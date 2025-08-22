import 'package:auto_size_text/auto_size_text.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/widgets/custom_circular_button.dart';
import 'package:evaluation/app/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/take_quiz_controller.dart';

class TakeQuizView extends GetView<TakeQuizController> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOrangeColor,
      body: GetBuilder(
        init: Get.find<TakeQuizController>(),
        builder: (_) => (controller.data == null)
            ? Container()
            : Padding(
                padding: const EdgeInsets.all(10.0),
                child: SingleChildScrollView(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: Get.height * 0.05,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: AutoSizeText(
                            controller.data!.data()!['course'],
                            style: TextStyle(
                              color: kWhiteColor,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        Row(
                          children: [
                            AutoSizeText(
                              'Pin:',
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            AutoSizeText(
                              controller.data!.data()!['pin'],
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Get.height * 0.02,
                        ),
                        Row(
                          children: [
                            AutoSizeText(
                              'Passing Marks:',
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Spacer(),
                            AutoSizeText(
                              controller.data!.data()!['passingMarks'],
                              style: TextStyle(
                                color: kWhiteColor,
                                fontSize: 20,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                        SizedBox(
                          height: Get.height * 0.01,
                        ),
                        Divider(
                          thickness: 1.2,
                          color: kWhiteColor,
                        ),
                        SizedBox(
                          height: Get.height * 0.01,
                        ),
                        AutoSizeText(
                          'Question  1: ${controller.data!.data()!['test'][0]['question']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.1,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        AutoSizeText(
                          'Option 1: ${controller.data!.data()!['test'][0]['option1']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 2: ${controller.data!.data()!['test'][0]['option2']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 3: ${controller.data!.data()!['test'][0]['option3']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 4: ${controller.data!.data()!['test'][0]['option4']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        CustomTextField(
                          label: 'Correct Answer',
                          controller: controller.ans1,
                          keyboardType: TextInputType.number,
                          errorColor: kWhiteColor,
                          validator: (val) {
                            if (val!.isEmpty ||
                                int.parse(val) > 4 ||
                                int.parse(val) < 1 ||
                                !val.isNumericOnly) {
                              return 'Please fill the answer between 1 and 4';
                            }
                          },
                        ),
                        SizedBox(
                          height: Get.height * 0.02,
                        ),
                        AutoSizeText(
                          'Question 2 ${controller.data!.data()!['test'][1]['question']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.1,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        AutoSizeText(
                          'Option 1: ${controller.data!.data()!['test'][1]['option1']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 2: ${controller.data!.data()!['test'][1]['option2']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 3: ${controller.data!.data()!['test'][1]['option3']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 4: ${controller.data!.data()!['test'][1]['option4']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        CustomTextField(
                          label: 'Correct Answer',
                          controller: controller.ans2,
                          keyboardType: TextInputType.number,
                          errorColor: kWhiteColor,
                          validator: (val) {
                            if (val!.isEmpty ||
                                int.parse(val) > 4 ||
                                int.parse(val) < 1 ||
                                !val.isNumericOnly) {
                              return 'Please fill the answer between 1 and 4';
                            }
                          },
                        ),
                        SizedBox(
                          height: Get.height * 0.02,
                        ),
                        AutoSizeText(
                          'Question 3 ${controller.data!.data()!['test'][2]['question']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.1,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        AutoSizeText(
                          'Option 1: ${controller.data!.data()!['test'][2]['option1']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 2: ${controller.data!.data()!['test'][2]['option2']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 3: ${controller.data!.data()!['test'][2]['option3']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 4: ${controller.data!.data()!['test'][2]['option4']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        CustomTextField(
                          label: 'Correct Answer',
                          controller: controller.ans3,
                          keyboardType: TextInputType.number,
                          errorColor: kWhiteColor,
                          validator: (val) {
                            if (val!.isEmpty ||
                                int.parse(val) > 4 ||
                                int.parse(val) < 1 ||
                                !val.isNumericOnly) {
                              return 'Please fill the answer between 1 and 4';
                            }
                          },
                        ),
                        SizedBox(
                          height: Get.height * 0.02,
                        ),
                        AutoSizeText(
                          'Question  4: ${controller.data!.data()!['test'][3]['question']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.1,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        AutoSizeText(
                          'Option 1: ${controller.data!.data()!['test'][3]['option1']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 2: ${controller.data!.data()!['test'][3]['option2']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 3: ${controller.data!.data()!['test'][3]['option3']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 4: ${controller.data!.data()!['test'][3]['option4']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        CustomTextField(
                          label: 'Correct Answer',
                          controller: controller.ans4,
                          keyboardType: TextInputType.number,
                          errorColor: kWhiteColor,
                          validator: (val) {
                            if (val!.isEmpty ||
                                int.parse(val) > 4 ||
                                int.parse(val) < 1 ||
                                !val.isNumericOnly) {
                              return 'Please fill the answer between 1 and 4';
                            }
                          },
                        ),
                        SizedBox(
                          height: Get.height * 0.02,
                        ),
                        AutoSizeText(
                          'Question  5: ${controller.data!.data()!['test'][4]['question']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 18,
                            fontWeight: FontWeight.w400,
                            letterSpacing: 1.1,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        AutoSizeText(
                          'Option 1: ${controller.data!.data()!['test'][4]['option1']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 2: ${controller.data!.data()!['test'][4]['option2']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 3: ${controller.data!.data()!['test'][4]['option3']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        AutoSizeText(
                          'Option 4: ${controller.data!.data()!['test'][4]['option4']}',
                          style: TextStyle(
                            color: kWhiteColor,
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                        SizedBox(
                          height: 5,
                        ),
                        CustomTextField(
                          label: 'Correct Answer',
                          controller: controller.ans5,
                          keyboardType: TextInputType.number,
                          errorColor: kWhiteColor,
                          validator: (val) {
                            if (val!.isEmpty ||
                                int.parse(val) > 4 ||
                                int.parse(val) < 1 ||
                                !val.isNumericOnly) {
                              return 'Please fill the answer between 1 and 4';
                            }
                          },
                        ),
                        SizedBox(
                          height: Get.height * 0.02,
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: CustomCircularButton(
                            width: Get.width * 0.8,
                            height: Get.height * 0.06,
                            text: 'Submit Quiz',
                            textColor: kWhiteColor,
                            color: kBlackColor,
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                controller.submitQuiz(context);
                              }
                            },
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
      ),
    );
  }
}
