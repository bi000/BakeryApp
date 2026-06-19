import 'package:cake_home/Features/Home/Domain/entities/sub_category_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ButtonItemsNotifier extends StateNotifier<List<String>> {
  ButtonItemsNotifier() : super([]);
  void getTButtonType(List<SubCategoryEntity> data) {
    final List<String> types = [];
    for (final item in data) {
      final type = item.type.trim(); //remove extra whitespace
      if (type.isNotEmpty && !types.contains(type)) {
        //add if item is not added
        types.add(type);
      }
    }
    state = types;
  }
}

final buttonNotifier = StateNotifierProvider<ButtonItemsNotifier, List<String>>(
  (ref) => ButtonItemsNotifier(),
);

class UpdataButtonIndex extends StateNotifier<int> {
  UpdataButtonIndex() : super(0);
  void updateState(int index) {
    state = index;
  }
}

final indexNotifier = StateNotifierProvider<UpdataButtonIndex, int>(
  (ref) => UpdataButtonIndex(),
);

class FilterItemNotifier extends StateNotifier<List<SubCategoryEntity>> {
  FilterItemNotifier() : super([]);
  void filterData(List<SubCategoryEntity> categoryData, String selectCategory) {
    print(categoryData.length);
    if (selectCategory == "All") {
      state = categoryData;
    } else {
      state = categoryData.where((e) => e.type == selectCategory).toList();
    }
    for (var item in state) {
      print("name: ${item.title}, type: ${item.img}");
    }
  }
}

final filterDataNotifier =
    StateNotifierProvider<FilterItemNotifier, List<SubCategoryEntity>>(
      (ref) => FilterItemNotifier(),
    );
