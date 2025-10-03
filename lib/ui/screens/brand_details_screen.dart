import 'dart:developer';

import 'package:brand_module_assignment/framework/controller/brand_controller/demo_all_api_ctrl.dart';
import 'package:brand_module_assignment/framework/provider/brand/brand_service_provider.dart';
import 'package:brand_module_assignment/framework/provider/brand/brandsDetailsProvider.dart';
import 'package:brand_module_assignment/framework/provider/brand/demo_all_api_provider.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:brand_module_assignment/framework/utils/comman_fun/my_date_fromatter.dart';
import 'package:brand_module_assignment/ui/utils/my_cache_img_loader/my_cache_img_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandDetailsScreen extends ConsumerStatefulWidget {
  const BrandDetailsScreen({super.key});

  @override
  ConsumerState<BrandDetailsScreen> createState() => _BrandDetailsScreenState();
}

class _BrandDetailsScreenState extends ConsumerState<BrandDetailsScreen> {
  @override
  void initState() {
    super.initState();
    ref.read(brandServiceProvider.notifier).fetchUpdatedBrandDetails();
  }

  @override
  Widget build(BuildContext context) {
    log("In Build");
    return Scaffold(
      appBar: AppBar(
        title: Text("Brand Details"),
        actions: [
          IconButton(
            onPressed: ref
                .read(brandServiceProvider.notifier)
                .fetchUpdatedBrandDetails,
            icon: Icon(Icons.refresh),
          ),
        ],
      ),
      body: ListView(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 10.h),
        children: [
          Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) {
              String? logoUrl = ref.watch(
                brandDetailProvider.select((selector) => selector.logoUrl),
              );
              if (logoUrl != null) {
                return MyCacheImgLoader(
                  imgUrl: logoUrl,
                  height: 350.h,
                  width: double.maxFinite,
                );
              } else {
                return Card(
                  child: Container(
                    height: 350.h,
                    width: double.maxFinite,
                    alignment: Alignment.center,
                    child: FittedBox(child: Text("No Image available")),
                  ),
                );
              }
            },
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                log("In title update");
                return Text(
                  "Name: ${ref.watch(brandDetailProvider.select((selector) => selector.name)) ?? "No data"}",
                );
              },
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                log("In desc update");
                return Text(
                  "Description: ${ref.watch(brandDetailProvider.select((selector) => selector.description)) ?? "No data"}",
                );
              },
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) => Text(
                "Website: ${ref.watch(brandDetailProvider.select((selector) => selector.website)) ?? "No Data"}",
              ),
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) => Text(
                "Status: ${ref.watch(brandDetailProvider.select((selector) => selector.isActive)) == 1 ? "Active" : "InActive"}",
              ),
            ),
          ),
          10.verticalSpace,
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "Created at: ${ref.read(brandDetailProvider.select((selector) => selector.createdAt)) != null ? getFormatedDate(date: ref.read(brandDetailProvider.select((selector) => selector.createdAt!))) : "No data"}",
            ),
          ),
          10.verticalSpace,
          Align(
            alignment: Alignment.centerLeft,
            child: Consumer(
              builder: (BuildContext context, WidgetRef ref, Widget? child) {
                DateTime? date = ref.watch(
                  brandDetailProvider.select((selector) => selector.updatedAt),
                );
                return Text(
                  "Updated at: ${date != null ? getFormatedDate(date: date) : "No data"}",
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
