import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class MyTextFormFieldModel {
  final String name;
  final bool readOnly;
  final TextInputType textInputType;
  final bool obsureText;
  final int maxLines;
  final int minLines;
  final TextEditingController editingController = TextEditingController();
  final List<TextInputFormatter>? inputFormatter;
  final GlobalKey<FormFieldState>? globalKey;

  final int? maxLength;

  final String? Function(String?)? validator;
  void Function(String)? onChange;

  MyTextFormFieldModel({
    required this.name,
    this.textInputType = TextInputType.name,
    this.maxLines = 2,
    this.minLines = 1,
    this.globalKey,
    this.obsureText = false,
    this.inputFormatter,
    this.readOnly = false,
    this.validator,
    this.onChange,
    this.maxLength,
  });
}
