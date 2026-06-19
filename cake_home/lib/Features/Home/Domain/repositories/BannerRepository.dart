import 'package:cake_home/Features/Home/Domain/entities/Banner_model.dart';

abstract class ProductBannerRepository {
  Future<List<ProductBannerModel>> productBanner();
}
