import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

import '../controllers/teacher_test_view_controller.dart';

class TeacherTestViewView extends GetView<TeacherTestViewController> {
  final String quizId = Get.arguments[0];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: kOrangeColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          InkWell(
            onTap: () {
              controller.deleteTest(quizId, context);
            },
            child: Icon(
              Icons.delete,
            ),
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              StreamBuilder(
                stream: FirebaseFirestore.instance
                    .collection('quizes')
                    .doc(quizId)
                    .get()
                    .asStream(),
                builder: ((BuildContext context, AsyncSnapshot snapshot) {
                  if (snapshot.hasData) {
                    print(snapshot.data['test']);
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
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
                              snapshot.data['pin'],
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
                              snapshot.data['passingMarks'],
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
                        for (int i = 0; i < 5; i++) ...[
                          AutoSizeText(
                            'Question ${i + 1}: ${snapshot.data['test'][i]['question']}',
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
                            'Option 1: ${snapshot.data['test'][i]['option1']}',
                            style: TextStyle(
                              color: kWhiteColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          AutoSizeText(
                            'Option 2: ${snapshot.data['test'][i]['option2']}',
                            style: TextStyle(
                              color: kWhiteColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          AutoSizeText(
                            'Option 3: ${snapshot.data['test'][i]['option3']}',
                            style: TextStyle(
                              color: kWhiteColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          AutoSizeText(
                            'Option 4: ${snapshot.data['test'][i]['option4']}',
                            style: TextStyle(
                              color: kWhiteColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          AutoSizeText(
                            'Correct Answer: ${snapshot.data['test'][i]['answer']}',
                            style: TextStyle(
                              color: kWhiteColor,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          SizedBox(
                            height: Get.height * 0.02,
                          ),
                        ],
                        Divider(
                          thickness: 1.2,
                          color: kWhiteColor,
                        ),
                        StreamBuilder(
                          stream: FirebaseFirestore.instance
                              .collection('results')
                              .where('quiz', isEqualTo: quizId)
                              .get()
                              .asStream(),
                          builder: ((BuildContext context,
                              AsyncSnapshot userSnapshot) {
                            if (userSnapshot.hasData) {
                              print(userSnapshot.data.docs.length);
                              return Column(
                                children: [
                                  for (var i = 0;
                                      i < userSnapshot.data.docs.length;
                                      i++) ...[
                                    ListTile(
                                      title: Text(
                                        userSnapshot.data.docs[i]
                                            ['studentName'],
                                        style: TextStyle(
                                          color: kWhiteColor,
                                        ),
                                      ),
                                      subtitle: Text(
                                        'Marks: ${userSnapshot.data.docs[i]['marks']}',
                                        style: TextStyle(
                                          color: kWhiteColor,
                                        ),
                                      ),
                                      trailing: Text(
                                        'Status: ${userSnapshot.data.docs[i]['staus']}',
                                        style: TextStyle(
                                          color: kWhiteColor,
                                        ),
                                      ),
                                    ),
                                  ]
                                ],
                              );
                            } else {
                              return Container();
                            }
                          }),
                        ),
                      ],
                    );
                  } else {
                    return kCircularIndicator;
                  }
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
