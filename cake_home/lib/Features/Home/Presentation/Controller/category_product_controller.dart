//reading Dio(),
import 'package:cake_home/Features/Home/Data/dataSource/remote_category.dart';
import 'package:cake_home/Features/Home/Data/repositories/category_repo.dart';
import 'package:cake_home/Features/Home/Domain/entities/Main_category_entity.dart';
import 'package:cake_home/Features/Home/Domain/useCase/product_useCase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(baseUrl: 'http://127.0.0.1:8000/product/'));
});

// dependency injection
final dataProvider = Provider<RemoteCategory>((ref) {
  final readDio = ref.read(dioProvider);
  return RemoteCategory(dio: readDio);
});

final repoImpProvider = Provider<CategoryRepoImp>((ref) {
  final repoProvider = ref.read(dataProvider);
  return CategoryRepoImp(productData: repoProvider);
});

final useCaseProvider = Provider<ProductUsecase>((ref) {
  final readRepo = ref.read(repoImpProvider);
  return ProductUsecase(productrepository: readRepo);
});

class CategoryProvider extends AsyncNotifier<List<MainCategoryEntity>> {
  late final ProductUsecase useCase;
  @override
  Future<List<MainCategoryEntity>> build() async {
    final useCaseValue = ref.read(useCaseProvider);
    return await useCaseValue();
  }
}

final categoryNotifier =
    AsyncNotifierProvider<CategoryProvider, List<MainCategoryEntity>>(
      CategoryProvider.new,
    );
