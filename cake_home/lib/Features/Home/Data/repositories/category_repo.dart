import 'package:cake_home/Features/Home/Data/dataSource/remote_category.dart';
import 'package:cake_home/Features/Home/Domain/entities/Main_category_entity.dart';
import 'package:cake_home/Features/Home/Domain/repositories/productRepository.dart';

class CategoryRepoImp extends Productrepository {
  final RemoteCategory productData;
  CategoryRepoImp({required this.productData});
  @override
  Future<List<MainCategoryEntity>> getCategories() async {
    return await productData.getCategoryItem();
  }
}
