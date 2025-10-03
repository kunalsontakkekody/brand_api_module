import 'dart:async';

import 'package:brand_module_assignment/framework/provider/brand/loading_provider.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/all_brand_fetch_response_model.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../provider/brand/brand_service_provider.dart';
import '../../repository/brand/model/brand_model.dart';

class AllBrandsController extends AsyncNotifier<List<BrandModel>> {
  final int _pageLimit = 6;

  int _pageNo = 1;

  late List<BrandModel> allBrandsList;

  final ScrollController scrollController = ScrollController();

  late AllBrandFetchResponseModel _allBrandFetchResponseModel;

  Future<void> updateInvalidate() async {
    allBrandsList.clear();
    for (int i = 1; i <= _pageNo; i++) {
      AllBrandFetchResponseModel? response = await ref
          .read(brandServiceProvider)
          .fetchAllBrandsByLimitAndPageNo(pageNo: i, limit: _pageLimit);
      if (response != null) {
        if (i == _pageNo) {
          _allBrandFetchResponseModel = response;
        }
        if (response.data != null) {
          allBrandsList = [...allBrandsList, ...response.data!];
          //allBrandsList.addAll(response.data!);
        }
      }
    }
    state = AsyncValue.data(allBrandsList);
  }

  void addListener() {
    scrollController.addListener(() {
      if (scrollController.offset >=
          scrollController.position.maxScrollExtent - 120.h) {
        loadMoreData();
      }
    });
  }

  void removeListener() {
    scrollController.removeListener(() {});
    scrollController.dispose();
  }

  Future<void> _fetchBrandPage() async {
    AllBrandFetchResponseModel? response = await ref
        .read(brandServiceProvider)
        .fetchAllBrandsByLimitAndPageNo(pageNo: _pageNo, limit: _pageLimit);
    if (response != null) {
      _allBrandFetchResponseModel = response;
      if (response.data != null) {
        allBrandsList = [...allBrandsList, ...response.data!];
        print("bfdfdd=========");
        state = AsyncValue.data(allBrandsList);
      }
    }
  }

  @override
  Future<List<BrandModel>> build() async {
    allBrandsList = [];
    _pageNo = 1;
    await _fetchBrandPage();
    return allBrandsList;
  }

  Future<void> fetchNextPage() async {
    _pageNo++;
    await _fetchBrandPage();
  }

  Future<void> loadMoreData() async {
    if (ref.read(loadingProvider) || !_doesHasMorePages()) {
      return;
    }
    ref.read(loadingProvider.notifier).state = true;
    await Future.delayed(Duration(milliseconds: 2000));
    await fetchNextPage();
    ref.read(loadingProvider.notifier).state = false;
  }

  bool _doesHasMorePages() {
    return _allBrandFetchResponseModel.pagination?.hasNext ?? false;
  }
}
