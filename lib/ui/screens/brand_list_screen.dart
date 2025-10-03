import 'package:brand_module_assignment/framework/provider/brand/all_brands_provider.dart';
import 'package:brand_module_assignment/framework/provider/brand/brand_service_provider.dart';
import 'package:brand_module_assignment/framework/provider/brand/loading_provider.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:brand_module_assignment/ui/utils/my_cache_img_loader/my_cache_img_loader.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class BrandListScreen extends ConsumerStatefulWidget {
  const BrandListScreen({super.key});

  @override
  ConsumerState<BrandListScreen> createState() => _BrandListScreenState();
}

class _BrandListScreenState extends ConsumerState<BrandListScreen> {
  @override
  void initState() {
    ref.read(allBrandsProvider.notifier).addListener();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: PopScope(
        onPopInvokedWithResult: (a, b) =>
            ref.read(allBrandsProvider.notifier).removeListener(),
        child: Scaffold(
          appBar: AppBar(
            title: Text('All Brands'),
            actions: [
              Consumer(
                builder: (BuildContext context, WidgetRef ref, Widget? child) {
                  int len = ref.watch(
                    allBrandsProvider.notifier.select(
                      (selector) => selector.allBrandsList.length,
                    ),
                  );
                  if (len <= 5) {
                    return IconButton(
                      onPressed: () => ref.invalidate(allBrandsProvider),
                      icon: Icon(Icons.refresh),
                    );
                  }
                  return SizedBox();
                },
              ),
            ],
          ),
          body: Consumer(
            builder: (BuildContext context, WidgetRef ref, Widget? child) => ref
                .watch(allBrandsProvider)
                .when(
                  data: (List<BrandModel> brandList) {
                    if (brandList.isEmpty) {
                      return Center(child: Text("No Data"));
                    }
                    return RefreshIndicator(
                      onRefresh: () async {
                        ref.invalidate(allBrandsProvider);
                        await Future.delayed(Duration(milliseconds: 400));
                      },
                      child: ListView.builder(
                        physics: const BouncingScrollPhysics(),

                        controller: ref
                            .read(allBrandsProvider.notifier)
                            .scrollController,
                        itemCount: brandList.length + 1,
                        padding: EdgeInsets.only(
                          left: 5.w,
                          right: 5.w,
                          top: 5.h,
                          bottom: 20.h,
                        ),
                        itemBuilder: (BuildContext context, int index) {
                          if (index >= brandList.length) {
                            return Consumer(
                              builder:
                                  (
                                    BuildContext context,
                                    WidgetRef ref,
                                    Widget? child,
                                  ) {
                                    bool isLoading = ref.watch(loadingProvider);
                                    if (isLoading) {
                                      return Center(
                                        child: CircularProgressIndicator(),
                                      );
                                    }
                                    return const SizedBox();
                                  },
                            );
                          }
                          final BrandModel bm = brandList[index];
                          return InkWell(
                            onTap: () => ref
                                .read(brandServiceProvider.notifier)
                                .pushBrandDetailScreen(bm: bm),
                            child:
                                Card(
                                  child: Padding(
                                    padding: EdgeInsets.symmetric(
                                      vertical: 10.h,
                                      horizontal: 10.w,
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        ListTile(
                                          contentPadding: EdgeInsets.zero,
                                          leading: MyCacheImgLoader(
                                            imgUrl: bm.logoUrl,
                                            height: 150.h,
                                            width: 50.w,
                                          ),
                                          title: Text(bm.name ?? "No data"),
                                          subtitle: Text(
                                            bm.website ?? "No data",
                                          ),
                                          trailing: Text(
                                            bm.isActive == 1
                                                ? "Active"
                                                : "InActive",
                                            style: TextStyle(fontSize: 10.sp),
                                          ),
                                        ),
                                        Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            IconButton(
                                              onPressed: () => ref
                                                  .read(
                                                    brandServiceProvider
                                                        .notifier,
                                                  )
                                                  .pushBrandAddEditScreen(
                                                    bm: bm,
                                                  ),
                                              icon: Icon(
                                                Icons.edit,
                                                size: 18.r,
                                              ),
                                            ),
                                            IconButton(
                                              onPressed: () => ref
                                                  .read(
                                                    brandServiceProvider
                                                        .notifier,
                                                  )
                                                  .deleteBrand(
                                                    bm: bm,
                                                    context: context,
                                                  ),
                                              icon: Icon(
                                                Icons.delete_outline_outlined,
                                                size: 18.r,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ).animate(
                                  effects: [
                                    SlideEffect(
                                      end: Offset.zero,
                                      begin: Offset(
                                        index % 2 == 0 ? 0.6 : -0.6,
                                        0,
                                      ),
                                    ),
                                    FadeEffect(end: 1, begin: 0.4),
                                  ],
                                ),
                          );
                        },
                      ),
                    );
                  },
                  error: (error, st) {
                    return Center(child: Text(error.toString()));
                  },
                  loading: () {
                    return Center(child: CircularProgressIndicator());
                  },
                ),
          ),
          floatingActionButton: FloatingActionButton(
            shape: CircleBorder(),
            onPressed: () => ref
                .read(brandServiceProvider.notifier)
                .pushBrandAddEditScreen(bm: null),
            child: Icon(Icons.add),
          ),
        ),
      ),
    );
  }
}
