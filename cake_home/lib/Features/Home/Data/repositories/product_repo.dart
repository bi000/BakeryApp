import 'package:cake_home/Features/Home/Data/dataSource/remoteData.dart';
import 'package:cake_home/Features/Home/Domain/entities/Banner_model.dart';
import 'package:cake_home/Features/Home/Domain/repositories/BannerRepository.dart';

class ProductBannerRepoImplement extends ProductBannerRepository {
  final BannerRemoteData data;
  ProductBannerRepoImplement({required this.data});
  @override
  Future<List<ProductBannerModel>> productBanner() async {
    return await data.getBanner();
  }
}
