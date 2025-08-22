import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ViewCourseView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Please Add/Select a course to proceed',
        ),
        backgroundColor: kOrangeColor,
        centerTitle: true,
      ),
      body: Container(
        color: kOrangeColor,
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('courses')
              .where(
                'id',
                isEqualTo: FirebaseAuth.instance.currentUser!.uid,
              )
              .snapshots(),
          builder: ((BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return (snapshot.data.docs.length == 0)
                  ? Center(
                      child: Image(
                        image: AssetImage(
                          'assets/images/7.png',
                        ),
                        width: Get.width * 0.3,
                        height: Get.height * 0.15,
                        // fit: BoxFit.contain,
                        fit: BoxFit.cover,
                      ),
                    )
                  : ListView.builder(
                      itemCount: snapshot.data.docs.length,
                      itemBuilder: (context, index) {
                        return InkWell(
                          onTap: () {
                            Get.defaultDialog(
                              title: 'Proceed to Quiz Creation',
                              middleText: 'Would You like to Create the quiz?',
                              radius: 10,
                              titlePadding: EdgeInsets.only(
                                top: 20,
                                left: 20,
                                right: 20,
                              ),
                              contentPadding: EdgeInsets.only(
                                top: 10,
                                left: 20,
                                right: 20,
                                bottom: 20,
                              ),
                              buttonColor: kOrangeColor,
                              confirmTextColor: kWhiteColor,
                              cancelTextColor: kBlackColor,
                              textConfirm: '   Continue   ',
                              textCancel: '    Cancel   ',
                              onConfirm: () {
                                Get.toNamed(
                                  Routes.CREATE_TEST,
                                  arguments: [
                                    snapshot.data.docs[index]['course'],
                                  ],
                                );
                              },
                              onCancel: () {
                                Get.back();
                              },
                              barrierDismissible: false,
                            );
                          },
                          child: Container(
                            width: Get.width * 0.8,
                            height: Get.height * 0.15,
                            margin: const EdgeInsets.all(30.0),
                            padding: const EdgeInsets.all(10.0),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10.0),
                              color: kWhiteColor,
                            ),
                            alignment: Alignment.center,
                            child: AutoSizeText(
                              snapshot.data.docs[index]['course'],
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 1.3,
                              ),
                              textAlign: TextAlign.center,
                              maxLines: 2,
                            ),
                          ),
                        );
                      },
                    );
            } else {
              return kCircularIndicatorCenter;
            }
          }),
        ),
      ),
    );
  }
}
