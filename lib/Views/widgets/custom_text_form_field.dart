import 'package:e_commerce_app/utils/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomTextFormField extends StatelessWidget{
  final String label;
  final String hint;
  final String iconPath;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool isPassword;
  final TextInputType keyboardType;

  const CustomTextFormField({
    super.key,
    required this.label,
    required this.hint,
    required this.iconPath,
     this.controller,
     this.validator,
     this.isPassword = false,
     this.keyboardType = TextInputType.text,
});

  @override
  Widget build(BuildContext context) {
    final bool isFocused = FocusScope.of(context).hasFocus;
    final Color iconColor = isFocused
    ? AppColors.secondaryTextColor : AppColors.secondaryTextColor;

    return SizedBox(
        width: MediaQuery.of(context).size.width * 0.9,
        child:TextFormField(
      controller: controller,
      obscureText: isPassword,
      keyboardType: keyboardType,
      style: TextStyle(color: AppColors.secondaryTextColor),

      validator: validator,

      decoration: InputDecoration(
        hintText: hint,
        labelText: label,

        contentPadding: EdgeInsets.symmetric(vertical: 20, horizontal: 40),

        labelStyle: TextStyle(
          fontSize: 20,
          color:  AppColors.secondaryTextColor,
        ),

        floatingLabelBehavior: FloatingLabelBehavior.always,

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
          borderSide: const BorderSide(color: AppColors.secondaryTextColor),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
          borderSide: const BorderSide(color: AppColors.primaryColor, width: 2),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(25)),
          borderSide: const BorderSide(color: AppColors.errorColor),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
          borderSide: const BorderSide(color: AppColors.errorColor, width: 2),
        ),

        suffixIcon: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SvgPicture.asset(
            iconPath,
            width: 20,
            height: 20,
            colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
          ),
        ),
      ),
    ));
  }

}