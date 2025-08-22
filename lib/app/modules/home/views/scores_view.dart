import 'package:auto_size_text/auto_size_text.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evaluation/app/constants/app_constants.dart';
import 'package:evaluation/app/routes/app_pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import 'package:get/get.dart';

class ScoresView extends GetView {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Welcome ${FirebaseAuth.instance.currentUser!.displayName}',
          style: TextStyle(
            color: kOrangeColor,
          ),
        ),
        backgroundColor: kWhiteColor,
      ),
      body: Container(
        padding: const EdgeInsets.all(20.0),
        // color: kOrangeColor,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/images/2.png',
            ),
          ),
        ),
        child: StreamBuilder(
          stream: FirebaseFirestore.instance
              .collection('results')
              .where(
                'studentId',
                isEqualTo: FirebaseAuth.instance.currentUser!.uid,
              )
              .snapshots(),
          builder: ((BuildContext context, AsyncSnapshot snapshot) {
            if (snapshot.hasData) {
              return (snapshot.data.docs.length == 0)
                  ? Center(
                      child: Text('You Havent attempted any quiz yet'),
                    )
                  : ListView.separated(
                      separatorBuilder: (context, int) => Divider(
                        thickness: 1.2,
                        color: kOrangeColor,
                      ),
                      itemCount: snapshot.data.docs.length,
                      itemBuilder: (context, i) {
                        return ListTile(
                          title: Text(
                            'Course: ${snapshot.data.docs[i]['course']}',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          subtitle: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Marks: ${snapshot.data.docs[i]['marks']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Passing Marks: ${snapshot.data.docs[i]['passingMarks']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Status: ${snapshot.data.docs[i]['staus']}',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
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
