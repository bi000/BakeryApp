import 'package:cake_home/Features/Home/Domain/entities/Main_category_entity.dart';

abstract class Productrepository {
  Future<List<MainCategoryEntity>> getCategories();
}
