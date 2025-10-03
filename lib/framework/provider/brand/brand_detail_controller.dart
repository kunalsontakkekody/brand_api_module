import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:flutter_riverpod/legacy.dart';

class BrandDetailController extends StateNotifier<BrandModel> {
  BrandDetailController(super.state);

  void updateBrandDetail({required BrandModel bm}) {
    state = bm;
  }

  void updateBrandDetailByValue({required BrandModel bm}) {
    // if (bm.name != state.name) {
    //   state.name = bm.name;
    // }
    // if (bm.description != state.description) {
    //   state.description = bm.description;
    // }
    // if (bm.isActive != state.isActive) {
    //   state.isActive = bm.isActive;
    // }
    // if (bm.website != state.website) {
    //   state.website = bm.website;
    // }
    // if (bm.logoUrl != state.logoUrl) {
    //   state.logoUrl = bm.logoUrl;
    // }
    // if (bm.updatedAt != state.updatedAt) {
    //   state.updatedAt != bm.updatedAt;
    // }
    state = bm;
  }
}
