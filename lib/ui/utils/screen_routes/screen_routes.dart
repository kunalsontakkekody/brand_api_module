import 'package:brand_module_assignment/ui/screens/add_update_screen.dart';
import 'package:brand_module_assignment/ui/screens/brand_details_screen.dart';
import 'package:brand_module_assignment/ui/screens/brand_list_screen.dart';
import 'package:flutter/cupertino.dart';

abstract class ScreenRoutes {
  //named screen routes
  static final String initialRoute = "/";
  static final String brandDetailsRoute = "/brand_details_screen";
  static final String addEditBrandRoute = "/add_update_brand_screen";

  static final GlobalKey<NavigatorState> navKey = GlobalKey<NavigatorState>();

  /// screen widget assigning to named routes
  static final Map<String, Widget Function(BuildContext)> routes = {
    initialRoute: (context) => const BrandListScreen(),
    brandDetailsRoute: (context) => const BrandDetailsScreen(),
    addEditBrandRoute: (context) => const AddUpdateScreen(),
  };
}
