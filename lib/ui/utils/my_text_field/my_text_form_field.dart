import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../framework/repository/my_text_field/model/my_text_form_field_model.dart';
import '../../utils/themes/border_styles.dart';

///this is ready made textformfield which has its inbuild decoration ,controller and styles,
/// just pass any properties to MyTextFormFieldModel which you want custom along with the name
class MyTextFormField extends ConsumerWidget {
  final MyTextFormFieldModel textFieldModel;

  const MyTextFormField({super.key, required this.textFieldModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return TextFormField(
      key: textFieldModel.globalKey,
      validator: textFieldModel.validator,
      maxLength: textFieldModel.maxLength,
      onChanged: textFieldModel.onChange,
      autovalidateMode: AutovalidateMode.onUserInteraction,
      readOnly: textFieldModel.readOnly,
      obscureText: textFieldModel.obsureText,
      inputFormatters: textFieldModel.inputFormatter,
      maxLines: textFieldModel.maxLines,
      minLines: textFieldModel.minLines,
      textInputAction: TextInputAction.next,
      controller: textFieldModel.editingController,
      keyboardType: textFieldModel.textInputType,
      style: TextStyle(fontSize: 16.sp),
      decoration: InputDecoration(
        hintText: textFieldModel.name,
        labelText: "Enter ${textFieldModel.name}",
        labelStyle: TextStyle(fontSize: 14.sp),
        hintStyle: TextStyle(fontSize: 14.sp),
        errorBorder: myErrorBorder,
        focusedErrorBorder: myErrorBorder,
        focusedBorder: myNormalBorder,
        enabledBorder: myNormalBorder,
        border: myNormalBorder,
      ),
    );
  }
}
