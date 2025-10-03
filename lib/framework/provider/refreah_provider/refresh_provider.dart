import 'package:brand_module_assignment/framework/controller/refresh_controller/refresh_controller.dart';
import 'package:flutter_riverpod/legacy.dart';

final StateNotifierProvider<RefreshController, bool> refreshProvider =
    StateNotifierProvider<RefreshController, bool>(
      (ref) => RefreshController(false),
    );
