import 'package:cake_home/Features/Category/Presentation/View/Widgets/itemCard.dart';
import 'package:cake_home/Features/Category/Presentation/View/Widgets/searchbar.dart';
import 'package:cake_home/Features/Category/Presentation/View/Widgets/subBanner.dart';
import 'package:cake_home/Features/Home/Domain/entities/sub_category_entity.dart';
import 'package:cake_home/Features/Product/Presentation/View/product.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SubCategoryPage extends ConsumerWidget {
  final List<SubCategoryEntity> subCategories;
  SubCategoryPage({super.key, required this.subCategories});
  final serach = TextEditingController();

  // Theme Colors
  static const Color primaryColor = Color(0xFF1B5E20);
  static const Color backgroundColor = Color(0xFFF5F7F5);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: Colors.grey[50],
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Category Page',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      // Body
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: ItemSearch(searchController: serach),
              ),
            ),
            SliverToBoxAdapter(child: const SizedBox(height: 10)),
            SliverToBoxAdapter(child: SubBanner(data: subCategories)),
            SliverToBoxAdapter(child: const SizedBox(height: 20)),
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsetsGeometry.all(16),
                child: const Text(
                  'Items:',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Roboto',
                    fontSize: 18,
                  ),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
            ),

            SliverToBoxAdapter(child: const SizedBox(height: 20)),
            SliverGrid(
              delegate: SliverChildBuilderDelegate((context, index) {
                final item = subCategories[index];
                return ItemCard(
                  name: item.title,
                  imageUrl: item.img,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProductCard(getProducts: item.product),
                    ),
                  ),
                );
              }, childCount: subCategories.length),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 4,
                mainAxisSpacing: 4,
                childAspectRatio: 0.95,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
