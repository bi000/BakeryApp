// dependency Injection(),
import 'package:cake_home/Features/Home/Data/dataSource/remoteData.dart';
import 'package:cake_home/Features/Home/Data/repositories/product_repo.dart';
import 'package:cake_home/Features/Home/Domain/entities/Banner_model.dart';
import 'package:cake_home/Features/Home/Domain/useCase/BannerUsecase.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final dioProvider = Provider<Dio>((ref) {
  return Dio(BaseOptions(baseUrl: 'http://127.0.0.1:8000/product/')); //api url
});
//injecting dio to the data model
//Provider are used expose read only value  it is immutable
final dataSourceProvider = Provider<BannerRemoteData>((ref) {
  final dio = ref.read(dioProvider);
  return BannerRemoteData(dio: dio);
});
final repoImplementsProvider = Provider<ProductBannerRepoImplement>((ref) {
  final readDataSource = ref.read(dataSourceProvider);
  return ProductBannerRepoImplement(data: readDataSource);
});
final useCaseProvider = Provider<BannerUseCase>((ref) {
  final readRepository = ref.read(repoImplementsProvider);
  return BannerUseCase(bannerrepository: readRepository);
});

class BannerNotifier extends AsyncNotifier<List<ProductBannerModel>> {
  late final BannerUseCase _useCase;

  @override
  Future<List<ProductBannerModel>> build() async {
    _useCase = ref.read(useCaseProvider);
    return await _useCase();
  }

  Future<void> refreshBanner() async {
    state = const AsyncLoading();

    state = await AsyncValue.guard(() async {
      return await _useCase();
    });
  }
}

final bannerProvider =
    AsyncNotifierProvider<BannerNotifier, List<ProductBannerModel>>(
      BannerNotifier.new,
    );
