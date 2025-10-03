import 'package:brand_module_assignment/framework/provider/refreah_provider/refresh_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../framework/repository/my_drop_down/model/my_drop_down_model.dart';
import '../../../framework/utils/comman_fun/first_cap_fun.dart';
import '../themes/border_styles.dart';

class MyDropDownButton extends ConsumerWidget {
  final MyDropDownModel myDropDownModel;

  const MyDropDownButton({super.key, required this.myDropDownModel});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(refreshProvider);
    return DropdownButtonFormField<Enum>(
      hint: Text(myDropDownModel.name),
      isExpanded: false,
      isDense: true,
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      value: myDropDownModel.selectedItem,
      validator: (Enum? enu) {
        if (enu == null) {
          return "Please select the choice";
        }
        return null;
      },
      borderRadius: BorderRadius.circular(20.r),
      items: List.generate(myDropDownModel.itemList.length, (i) {
        return DropdownMenuItem(
          value: myDropDownModel.itemList[i],
          child: Text(capFirstLetter(str: myDropDownModel.itemList[i].name)),
        );
      }),
      onChanged: (val) {
        myDropDownModel.selectedItem = val;
        ref.read(refreshProvider.notifier).refresh();
      },
      style: TextStyle(fontSize: 12.sp, color: Colors.black),
      decoration: InputDecoration(
        hintText: myDropDownModel.name,
        labelText: "Enter ${myDropDownModel.name}",
        errorBorder: myErrorBorder,
        labelStyle: TextStyle(fontSize: 11.sp),
        hintStyle: TextStyle(fontSize: 12.sp),
        focusedErrorBorder: myErrorBorder,
        focusedBorder: myNormalBorder,
        enabledBorder: myNormalBorder,
        border: myNormalBorder,
      ),
    );
  }
}
