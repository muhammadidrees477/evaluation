import 'package:flutter/material.dart';

final Color kBlackColor = Colors.black;
final Color kWhiteColor = Colors.white;
final Color kOrangeColor = Color(0xffF97A19);

String kDemoImage =
    'https://images.freeimages.com/images/large-previews/6e4/cemetary-1387449.jpg';

final Widget kCircularIndicator = CircularProgressIndicator(
  valueColor: AlwaysStoppedAnimation(kWhiteColor),
);

final Widget kCircularIndicatorCenter = Center(
  child: CircularProgressIndicator(
    valueColor: AlwaysStoppedAnimation(kWhiteColor),
  ),
);

SnackBar customSnackBar({required String content}) {
  return SnackBar(
    backgroundColor: kWhiteColor.withOpacity(0.8),
    content: Text(
      content,
      style: TextStyle(
        color: kBlackColor.withOpacity(0.4),
        letterSpacing: 0.5,
      ),
    ),
  );
}
