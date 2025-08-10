import 'package:flutter/material.dart';
import 'package:spms_app/theme.dart';

/// A reusable text field that supports icons and validation.
class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String hintText;
  final IconData? icon;
  final bool isPassword;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final void Function(String)? onFieldSubmitted;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.hintText,
    this.icon,
    this.isPassword = false,
    this.validator,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.onFieldSubmitted,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: isPassword,
      validator: validator,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      focusNode: focusNode,
      onFieldSubmitted: onFieldSubmitted,
      style: SPMSTheme.bodyMedium,
      decoration: SPMSTheme.inputDecoration.copyWith(
        hintText: hintText,
        hintStyle: SPMSTheme.bodyMedium.copyWith(color: SPMSTheme.subtleText),
        prefixIcon: icon != null 
            ? Icon(icon, color: SPMSTheme.subtleText, size: 20) 
            : null,
        suffixIcon: isPassword
            ? IconButton(
                icon: Icon(
                  Icons.visibility,
                  color: SPMSTheme.subtleText,
                ),
                onPressed: () {
                  // TODO: Add password visibility toggle logic
                },
              )
            : null,
      ),
    );
  }
}
