import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../constants/app_constants.dart';

class CustomTextField extends StatefulWidget {
  final String label;
  final bool isPassword;
  final TextInputType keyboardType;
  final TextEditingController controller;
  final Color errorColor;
  final String? Function(String?)? validator;

  CustomTextField({
    required this.label,
    this.isPassword = false,
    required this.keyboardType,
    required this.controller,
    this.errorColor = Colors.white,
    this.validator,
  });

  @override
  _CustomTextFieldState createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool _passwordVisible = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10.0,
        horizontal: 25.0,
      ),
      child: TextFormField(
        validator: widget.validator,
        controller: widget.controller,
        decoration: InputDecoration(
          hintText: widget.label,
          filled: true,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          fillColor: kWhiteColor,
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: kOrangeColor,
              width: 2.0,
            ),
            borderRadius: BorderRadius.circular(20.0),
          ),
          errorStyle: TextStyle(
            color: widget.errorColor,
          ),
          suffixIcon: (widget.isPassword)
              ? IconButton(
                  icon: Icon(
                    _passwordVisible ? Icons.visibility : Icons.visibility_off,
                    color: kOrangeColor,
                  ),
                  onPressed: () {
                    setState(() {
                      _passwordVisible = !_passwordVisible;
                    });
                  },
                )
              : null,
        ),
        keyboardType: widget.keyboardType,
        obscureText: (widget.isPassword) ? !_passwordVisible : false,
      ),
    );
  }
}
