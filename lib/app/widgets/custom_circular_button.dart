import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class CustomCircularButton extends StatelessWidget {
  final double width;
  final double height;
  final String text;
  final Color textColor;
  final VoidCallback onPressed;
  final bool isCircular;
  final Color color;
  const CustomCircularButton({
    Key? key,
    required this.width,
    required this.height,
    required this.text,
    required this.onPressed,
    this.textColor = Colors.white,
    this.color = const Color(0xffF97A19),
    this.isCircular = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(
            isCircular ? 20 : 10.0,
          ),
          color: color,
        ),
        height: height,
        width: width,
        child: Center(
          child: AutoSizeText(
            text,
            style: TextStyle(
              fontSize: 18,
              color: textColor,
              letterSpacing: 1.2,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }
}
