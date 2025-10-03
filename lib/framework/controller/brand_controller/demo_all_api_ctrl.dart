import 'package:brand_module_assignment/framework/repository/brand/model/brand_model.dart';
import 'package:brand_module_assignment/framework/utils/ui_state_model/ui_state.dart';
import 'package:flutter/cupertino.dart';

class DemoAllApiCtrl extends ChangeNotifier {
  final UIState<List<BrandModel>> allList = UIState<List<BrandModel>>();

  void refresh() {
    notifyListeners();
  }
}
