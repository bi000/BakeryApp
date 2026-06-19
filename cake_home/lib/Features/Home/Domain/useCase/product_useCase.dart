import 'package:cake_home/Features/Home/Domain/entities/Main_category_entity.dart';
import 'package:cake_home/Features/Home/Domain/repositories/productRepository.dart';

class ProductUsecase {
  final Productrepository productrepository;
  ProductUsecase({required this.productrepository});
  Future<List<MainCategoryEntity>> call() async {
    return await productrepository.getCategories();
  }
}
