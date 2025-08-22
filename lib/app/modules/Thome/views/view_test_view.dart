import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ViewTestView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'List of Quizes',
        ),
        backgroundColor: kOrangeColor,
        centerTitle: true,
      ),
      body: Container(
        color: kOrangeColor,
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('quizes')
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
                          'assets/images/6.png',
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
                            Get.toNamed(
                              Routes.TEACHER_TEST_VIEW,
                              arguments: [
                                snapshot.data.docs[index].id,
                              ],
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
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AutoSizeText(
                                  snapshot.data.docs[index]['pin'],
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.3,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                ),
                                AutoSizeText(
                                  snapshot.data.docs[index]['course'],
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: 1.3,
                                  ),
                                  textAlign: TextAlign.center,
                                  maxLines: 2,
                                ),
                              ],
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
