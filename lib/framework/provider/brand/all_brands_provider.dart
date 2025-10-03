import 'package:brand_module_assignment/framework/controller/all_brands_controller/all_brands_controller.dart';
import 'package:brand_module_assignment/framework/provider/brand/brand_service_provider.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

// final FutureProvider<List<BrandModel>> allBrandsProvider =
//     FutureProvider<List<BrandModel>>((ref) {
//       return ref.read(brandServiceProvider.notifier).fetchAllBrands();
//     });
//
final AsyncNotifierProvider<AllBrandsController, List<BrandModel>>
allBrandsProvider =
    AsyncNotifierProvider<AllBrandsController, List<BrandModel>>(() {
      return AllBrandsController();
    });
