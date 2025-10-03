import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

Future<bool> showAndAskPermission({
  required String question,
  required BuildContext context,
}) async {
  bool val = false;
  await showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: Text(question, style: TextStyle(fontSize: 15.sp)),
        actions: [
          InkWell(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              height: 40.h,
              width: 90.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.red,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                "No",
                style: TextStyle(color: Colors.white, fontSize: 13.sp),
              ),
            ),
          ),
          InkWell(
            onTap: () {
              val = true;
              Navigator.of(context).pop();
            },
            child: Container(
              height: 40.h,
              width: 90.w,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: Colors.green,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                "Yes",
                style: TextStyle(color: Colors.white, fontSize: 13.sp),
              ),
            ),
          ),
        ],
      );
    },
  );
  return val;
}
