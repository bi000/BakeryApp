import 'package:cake_home/Features/Category/Presentation/View/Widgets/subBannerImage.dart';
import 'package:cake_home/Features/Home/Domain/entities/sub_Categ_Banner.dart';
import 'package:cake_home/Features/Home/Domain/entities/sub_category_entity.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';

class SubBanner extends StatelessWidget {
  final List<SubCategoryEntity> data;
  const SubBanner({required this.data, super.key});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final dataItem = getSubBanner(data);
        // Responsive banner height
        double bannerHeight;
        if (width <= 320) {
          bannerHeight = 150;
        } else if (width < 600) {
          bannerHeight = width * 0.5;
        } else {
          bannerHeight = width * 0.3;
        }
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: CarouselSlider(
            options: CarouselOptions(
              height: bannerHeight,
              autoPlay: true,
              viewportFraction: 1,
              enlargeCenterPage: true,
              autoPlayInterval: const Duration(seconds: 3),
            ),
            items: dataItem.map((banner) {
              return BannerImage(imagePath: banner.image, height: bannerHeight);
            }).toList(),
          ),
        );
      },
    );
  }

  List<SubCategBanner> getSubBanner(List<SubCategoryEntity> data) {
    for (final dataItem in data) {
      return dataItem.subBanner;
    }
    return [];
  }
}
