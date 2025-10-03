class MyDropDownModel {
  final String name;
  final List<Enum> itemList;

  Enum? selectedItem;

  MyDropDownModel({
    required this.itemList,
    required this.name,
    this.selectedItem,
  });
}
