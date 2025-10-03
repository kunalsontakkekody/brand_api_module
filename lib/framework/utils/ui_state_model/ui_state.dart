import 'dart:async';

class UIState<T> {
  bool isLoading;
  T? success;
  StreamController<T> controller = StreamController<T>();
  dynamic request;
  bool isLoadMore;

  static final Finalizer<StreamController> _finalizer =
      Finalizer<StreamController>((callback) => callback.close());

  UIState({
    this.isLoading = false,
    this.isLoadMore = false,
    this.success,
    this.request,
  });
}
