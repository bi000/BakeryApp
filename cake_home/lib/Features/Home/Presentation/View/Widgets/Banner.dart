import 'package:cake_home/Features/Home/Presentation/Controller/banner_controller.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class BannerLayout extends ConsumerWidget {
  const BannerLayout({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final bannerState = ref.watch(bannerProvider);
    return bannerState.when(
      data: (banners) {
        return LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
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
                items: banners.map((banner) {
                  return _BannerImage(
                    imagePath: banner.image,
                    height: bannerHeight,
                  );
                }).toList(),
              ),
            );
          },
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stackTrace) => Center(child: Text(error.toString())),
    );
  }
}

class _BannerImage extends StatelessWidget {
  final String imagePath;
  final double height;
  const _BannerImage({required this.imagePath, required this.height});
  @override
  Widget build(BuildContext context) {
    // Replace with your Django base URL
    print(imagePath);
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.network(
          imagePath,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) {
            return const Center(child: Icon(Icons.broken_image));
          },
          loadingBuilder: (context, child, progress) {
            if (progress == null) return child;
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}
