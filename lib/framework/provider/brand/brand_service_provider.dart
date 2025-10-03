import 'package:brand_module_assignment/framework/controller/brand_controller/brand_controller.dart';
import 'package:brand_module_assignment/framework/repository/brand/contracts/brand_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final NotifierProvider<BrandController, BrandService> brandServiceProvider =
    NotifierProvider<BrandController, BrandService>(() => BrandController());
