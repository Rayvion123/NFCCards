import 'dart:core';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../constants/color_constants.dart';
import '../constants/string_constants.dart';

class CommonTextField extends StatelessWidget {
  final Function(String? value)? onChange;
  final FocusNode? focusNode;
  final TextEditingController controller;
  final String? hintText;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;
  final Widget? suffix;
  final Widget? prefix;
  final bool isRead;
  final bool obscureText;
  final bool autocorrect;
  final bool enableSuggestions;
  final int length;
  final int maxLines;
  final Color? borderColor;
  final Color? fillColor;
  final Color? hintColor;
  final double? borderRadius;
  final EdgeInsetsGeometry? contentPadding;
  final Function()? onTap;
  final ValueChanged<String>? onFieldSubmitted;
  final TextInputAction textInputAction;
  final TextCapitalization textCapitalization;
  final String? Function(String? value)? validator;
  final TextAlign textAlign;

  const CommonTextField({
    super.key,
    this.onChange,
    this.focusNode,
    required this.controller,
    this.hintText,
    this.keyboardType,
    this.inputFormatters,
    this.suffix,
    this.prefix,
    this.isRead = false,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.length = 256,
    this.maxLines = 1,
    this.borderColor,
    this.fillColor,
    this.hintColor,
    this.borderRadius,
    this.contentPadding,
    this.onTap,
    this.textInputAction = TextInputAction.done,
    this.textCapitalization = TextCapitalization.none,
    this.validator,
    this.textAlign = TextAlign.start,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      onFieldSubmitted: onFieldSubmitted,
      validator: validator,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      inputFormatters: inputFormatters ?? [],
      keyboardType: keyboardType ?? TextInputType.text,
      controller: controller,
      cursorColor: ColorConstants.primaryColor,
      readOnly: isRead,
      focusNode: focusNode,
      obscureText: obscureText,
      maxLength: length,
      textAlign: textAlign,
      textInputAction: textInputAction,
      obscuringCharacter: '*',
      textCapitalization: textCapitalization,
      onChanged: onChange ?? (value) {},
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      style: TextStyle(
        color: ColorConstants.color0A0A0A,
        fontSize: 16,
        fontFamily: StringConstants.fontFamilyArimo,
        fontWeight: FontWeight.w400,
      ),
      onTap: onTap,
      decoration: InputDecoration(
        fillColor: fillColor,
        filled: fillColor != null,
        errorMaxLines: 3,
        suffixIconConstraints: BoxConstraints(minHeight: 24, minWidth: 24),
        prefixIconConstraints: BoxConstraints(minHeight: 24, minWidth: 24),
        prefixIcon: prefix,
        counterText: '',
        hintText: hintText,
        hintStyle: TextStyle(
          color: hintColor ?? ColorConstants.color0A0A0A.withValues(alpha: .5),
          fontSize: 16,
          fontFamily: StringConstants.fontFamilyArimo,
          fontWeight: FontWeight.w400,
        ),
        errorText: null,
        border: border(borderColor, borderRadius),
        enabledBorder: border(borderColor, borderRadius),
        focusedBorder: focusedBorder(borderColor, borderRadius),
        disabledBorder: border(borderColor, borderRadius),
        focusedErrorBorder: errorBorder(borderRadius),
        suffixIcon: suffix,
        errorBorder: errorBorder(borderRadius),
        contentPadding:
            contentPadding ?? EdgeInsets.symmetric(horizontal: 8, vertical: 12),
      ),
    );
  }
}

OutlineInputBorder border(Color? borderColor, double? borderRadius) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 8),
      borderSide: BorderSide(
        width: 1,
        color: borderColor ?? ColorConstants.colorD1D5DC,
      ),
    );

OutlineInputBorder focusedBorder(Color? borderColor, double? borderRadius) =>
    OutlineInputBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? 8),
      borderSide: BorderSide(
        width: 1,
        color: borderColor ?? ColorConstants.primaryColor,
      ),
    );

OutlineInputBorder errorBorder(double? borderRadius) => OutlineInputBorder(
  borderRadius: BorderRadius.circular(borderRadius ?? 8),
  borderSide: BorderSide(width: 1, color: ColorConstants.colorFF2C20),
);
