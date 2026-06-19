import 'package:cake_home/Features/Home/Domain/entities/Banner_model.dart';
import 'package:cake_home/Features/Home/Domain/repositories/BannerRepository.dart';

class BannerUseCase {
  final ProductBannerRepository bannerrepository;
  BannerUseCase({required this.bannerrepository});
  Future<List<ProductBannerModel>> call() async {
    return await bannerrepository
        .productBanner(); // should return productBannerModel
  }
}
