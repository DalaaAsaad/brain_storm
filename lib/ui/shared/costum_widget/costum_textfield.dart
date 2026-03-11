import 'dart:ffi';

import 'package:brain_storm/ui/shared/shared_widget/color.dart';
import 'package:brain_storm/ui/shared/shared_widget/utiles.dart';
import 'package:flutter/material.dart';

class CostumTextField extends StatelessWidget {
  final String hintField;
  final TextEditingController? textfieldControler;
  final String? Function(String?)? validator;
  final bool obscureText;

  final VoidCallback? onVisibilityTap;
  const CostumTextField(
      {super.key,
      required this.hintField,
      this.textfieldControler,
      this.validator,
      this.onVisibilityTap,
      required this.obscureText});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.only(
        start: screenWidth(30),
        end: screenWidth(15),
        top: screenWidth(40),
      ),
      child: TextFormField(
        obscureText: obscureText,
        validator: validator,
        controller: textfieldControler,
        decoration: InputDecoration(
          filled: true,
          fillColor: AppColor.white,
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(color: AppColor.white),
            borderRadius: BorderRadius.circular(15),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColor.red, width: 1.5),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColor.ChelseaGem, width: 1.5),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: BorderSide(color: Colors.red),
            borderRadius: BorderRadius.circular(12),
          ),
          hintText: hintField,
          hintStyle: TextStyle(color: AppColor.gray, fontSize: 15),
        ),
      ),
    );
  }
}
