import 'package:brand_module_assignment/framework/provider/brand/brand_detail_controller.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:flutter_riverpod/legacy.dart';

final StateNotifierProvider<BrandDetailController, BrandModel>
brandDetailProvider = StateNotifierProvider<BrandDetailController, BrandModel>(
  (ref) => BrandDetailController(BrandModel()),
);
