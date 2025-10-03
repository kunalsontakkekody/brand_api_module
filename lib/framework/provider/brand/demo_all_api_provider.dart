import 'package:brand_module_assignment/framework/controller/brand_controller/demo_all_api_ctrl.dart';
import 'package:flutter_riverpod/legacy.dart';

final ChangeNotifierProvider<DemoAllApiCtrl> demoAllApiProvider =
    ChangeNotifierProvider<DemoAllApiCtrl>((ref) {
      return DemoAllApiCtrl();
    });
