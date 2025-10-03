import 'package:flutter_riverpod/legacy.dart';

class RefreshController extends StateNotifier<bool> {
  RefreshController(super.state);

  void refresh() {
    state = !state;
  }
}
