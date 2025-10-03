import 'dart:async';
import 'dart:io';

import 'package:brand_module_assignment/framework/provider/brand/all_brands_provider.dart';
import 'package:brand_module_assignment/framework/provider/brand/brandsDetailsProvider.dart';
import 'package:brand_module_assignment/framework/provider/img_picker_provider/img_picker_provider.dart';
import 'package:brand_module_assignment/framework/repository/brand/contracts/brand_service.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_create_response_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:brand_module_assignment/framework/repository/brand/repository/brand_service_impl.dart';
import 'package:brand_module_assignment/framework/repository/my_drop_down/model/my_drop_down_model.dart';
import 'package:brand_module_assignment/framework/repository/my_text_field/model/my_text_form_field_model.dart';
import 'package:brand_module_assignment/framework/utils/app_enums/active_choice.dart';
import 'package:brand_module_assignment/framework/utils/app_enums/app_enums.dart';
import 'package:brand_module_assignment/ui/utils/app_network_loader/app_network_loader.dart';
import 'package:brand_module_assignment/ui/utils/app_snack_bar/app_snack_bar.dart';
import 'package:brand_module_assignment/ui/utils/premission_ask_pop_up/custom_permission_ask_popup.dart';
import 'package:brand_module_assignment/ui/utils/screen_routes/screen_routes.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BrandController extends Notifier<BrandService> {
  BrandModel? editBm;

  final MyTextFormFieldModel nameField = MyTextFormFieldModel(
    name: "Name",
    validator: _validator,
  );
  final MyTextFormFieldModel descField = MyTextFormFieldModel(
    name: "Description",
    validator: _validator,
  );

  static final String _urlPattern =
      r"(https?|http)://([-A-Z0-9.]+)(/[-A-Z0-9+&@#/%=~_|!:,.;]*)?(\?[A-Z0-9+&@#/%=~_|!:‌​,.;]*)?";

  final MyTextFormFieldModel webSiteField = MyTextFormFieldModel(
    name: "Website",
    validator: (String? val) {
      if (val == null || val.isEmpty) {
        return "Please enter website";
      } else if (!(Uri.tryParse(val)?.hasAbsolutePath ?? false)) {
        //else if (!(_urlPattern.startsWith(val))) {
        return "Please enter valid website";
      }
    },
  );

  final MyDropDownModel activeDropDown = MyDropDownModel(
    itemList: ActiveChoice.values.toList(),
    name: "Choice",
  );

  static String? _validator(String? data) {
    if (data == null || data.trim().isEmpty) {
      return "Please enter data";
    }
    return null;
  }

  final GlobalKey<FormState> key = GlobalKey<FormState>();

  @override
  BrandService build() {
    return BrandServiceImpl();
  }

  //final Map<int, BrandModel> _cacheBrands = {};

  Future<List<BrandModel>> fetchAllBrands() async {
    List<BrandModel> list = await state.fetchAllBrands();
    // _cacheBrands.clear();
    // for (BrandModel bm in list) {
    //   if (bm.id != null) _cacheBrands[bm.id!] = bm;
    // }
    return list;
  }

  void pushBrandDetailScreen({required BrandModel bm}) {
    ref.read(brandDetailProvider.notifier).updateBrandDetail(bm: bm);
    ScreenRoutes.navKey.currentState?.pushNamed(ScreenRoutes.brandDetailsRoute);
  }

  Future<void> updateOrCreateBrand() async {
    if (!(key.currentState?.validate() ?? false)) {
      return;
    }
    if (editBm == null && ref.read(imgPickerProvider) == null) {
      AppSnackBar.showMyCustomSnackBar(
        txt: "Please add the img",
        snackInfo: SnackInfoEnum.failure,
      );
      return;
    }
    String name = nameField.editingController.text.trim();
    String desc = descField.editingController.text.trim();
    String webSite = webSiteField.editingController.text.trim();
    BrandCreateUpdateResponseModel? val;
    ActiveChoice ac = activeDropDown.selectedItem as ActiveChoice;
    AppNetworkLoader.showAppNetworkLoader();
    if (editBm == null) {
      BrandModel brand = BrandModel(
        name: name,
        description: desc,
        website: webSite,
        isActive: ac == ActiveChoice.active ? 1 : 0,
      );
      val = await state.createBrand(brand: brand);
    } else {
      editBm?.name = name;
      editBm?.description = desc;
      editBm?.website = webSite;
      editBm?.isActive = (ac == ActiveChoice.active) ? 1 : 0;
      val = await state.updateBrand(brand: editBm!);
    }

    if (val != null &&
        val.message != null &&
        val.data != null &&
        val.data!.id != null) {
      bool value = true;
      if (ref.read(imgPickerProvider) != null) {
        value = await state.uploadFileById(
          id: val.data!.id!,
          file: ref.read(imgPickerProvider)!,
        );
      }
      if (value) {
        ref.read(allBrandsProvider.notifier).updateInvalidate();
        //ref.invalidate(allBrandsProvider);
        ScreenRoutes.navKey.currentState?.pop();
        AppSnackBar.showMyCustomSnackBar(
          txt: val.message!,
          snackInfo: SnackInfoEnum.success,
        );
      }
    }
    AppNetworkLoader.removeLoader();
  }

  void pushBrandAddEditScreen({required BrandModel? bm}) {
    if (bm != null) {
      ref.read(imgPickerProvider.notifier).state = null;
      nameField.editingController.text = bm.name ?? "";
      descField.editingController.text = bm.description ?? "";
      webSiteField.editingController.text = bm.website ?? "";
      activeDropDown.selectedItem = bm.isActive == 1
          ? ActiveChoice.active
          : ActiveChoice.inActive;
      editBm = bm;
    } else {
      ref.read(imgPickerProvider.notifier).state = null;
      nameField.editingController.clear();
      descField.editingController.clear();
      webSiteField.editingController.clear();
      activeDropDown.selectedItem = null;
      editBm = null;
    }

    ScreenRoutes.navKey.currentState?.pushNamed(ScreenRoutes.addEditBrandRoute);
  }

  Future<void> fetchUpdatedBrandDetails() async {
    BrandModel bm = ref.read(brandDetailProvider);
    if (bm.id == null) {
      AppSnackBar.showMyCustomSnackBar(
        txt: "null is fetched ",
        snackInfo: SnackInfoEnum.failure,
      );
      return;
    }
    BrandModel? newBm = await state.fetchBrandById(id: bm.id!);
    if (newBm != null && newBm.id != null) {
      //_cacheBrands[newBm.id!] = newBm;
      ref
          .read(brandDetailProvider.notifier)
          .updateBrandDetailByValue(bm: newBm);
    } else {
      AppSnackBar.showMyCustomSnackBar(
        txt:
            "This brand is deleted by any other user, please go back refresh the page",
        snackInfo: SnackInfoEnum.failure,
      );
    }
  }

  Future<void> deleteBrand({
    required BrandModel bm,
    required BuildContext context,
  }) async {
    bool val = await showAndAskPermission(
      question: "Are you sure you want to delete?",
      context: context,
    );
    if (val && bm.id != null) {
      AppNetworkLoader.showAppNetworkLoader();
      val = await state.deleteBrandById(id: bm.id!);
      if (val) {
        ref.read(allBrandsProvider.notifier).updateInvalidate();
        //ref.invalidate(allBrandsProvider);
        AppSnackBar.showMyCustomSnackBar(
          txt: "Brand ${bm.name} deleted successfully",
          snackInfo: SnackInfoEnum.success,
        );
      }
      AppNetworkLoader.removeLoader();
    }
  }

  Future<void> pickOrReplaceImg() async {
    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['jpeg', 'png', 'webp'],
    );
    if (result != null &&
        result.files.isNotEmpty &&
        result.files.first.path != null) {
      File file = File(result.files.first.path!);
      int sizeInBytes = file.lengthSync();
      double sizeInMb = sizeInBytes / (1024 * 1024);
      if (sizeInMb > 2) {
        AppSnackBar.showMyCustomSnackBar(
          txt: "Please pick img below 2 mb",
          snackInfo: SnackInfoEnum.failure,
        );
        return;
      }
      ref.read(imgPickerProvider.notifier).state = file;
    }
  }
}
