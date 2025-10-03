import 'dart:io';

import 'package:brand_module_assignment/framework/provider/brand/brand_service_provider.dart';
import 'package:brand_module_assignment/framework/provider/brand/demo_all_api_provider.dart';
import 'package:brand_module_assignment/framework/provider/img_picker_provider/img_picker_provider.dart';
import 'package:brand_module_assignment/ui/utils/my_drop_down/my_drop_down_button.dart';
import 'package:brand_module_assignment/ui/utils/my_text_field/my_text_form_field.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AddUpdateScreen extends ConsumerStatefulWidget {
  const AddUpdateScreen({super.key});

  @override
  ConsumerState<AddUpdateScreen> createState() => _AddUpdateScreenState();
}

class _AddUpdateScreenState extends ConsumerState<AddUpdateScreen> {
  late final bool _isEdit;

  @override
  void initState() {
    super.initState();
    _isEdit = ref.read(brandServiceProvider.notifier).editBm != null;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(_isEdit ? "Update Brand" : "Add Brand")),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        children: [
          Align(
            alignment: Alignment.center,
            child: InkWell(
              borderRadius: BorderRadius.circular(50.r),
              onTap: () =>
                  ref.read(brandServiceProvider.notifier).pickOrReplaceImg(),
              child: Consumer(
                builder: (BuildContext context, WidgetRef ref, Widget? child) {
                  File? file = ref.watch(imgPickerProvider);
                  String? logoUrl = ref
                      .read(brandServiceProvider.notifier)
                      .editBm
                      ?.logoUrl;
                  return CircleAvatar(
                    radius: 80.r,
                    backgroundImage: file != null
                        ? FileImage(file)
                        : logoUrl != null
                        ? CachedNetworkImageProvider(logoUrl)
                        : null,
                    child: file == null && logoUrl == null
                        ? Icon(Icons.add, size: 55.r)
                        : null,
                  );
                },
              ),
            ),
          ),
          20.verticalSpace,
          Form(
            key: ref.read(brandServiceProvider.notifier).key,
            child: Column(
              spacing: 10.h,
              children: [
                MyTextFormField(
                  textFieldModel: ref
                      .read(brandServiceProvider.notifier)
                      .nameField,
                ),
                MyTextFormField(
                  textFieldModel: ref
                      .read(brandServiceProvider.notifier)
                      .descField,
                ),
                MyTextFormField(
                  textFieldModel: ref
                      .read(brandServiceProvider.notifier)
                      .webSiteField,
                ),
                MyDropDownButton(
                  myDropDownModel: ref
                      .read(brandServiceProvider.notifier)
                      .activeDropDown,
                ),
              ],
            ),
          ),
          30.verticalSpace,
          ElevatedButton(
            onPressed: ref
                .read(brandServiceProvider.notifier)
                .updateOrCreateBrand,
            child: Text(_isEdit ? "Update" : "Create"),
          ),
        ],
      ),
    );
  }
}
