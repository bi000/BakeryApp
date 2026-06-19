import 'package:cake_home/Features/Category/Presentation/View/category.dart';
import 'package:cake_home/Features/Home/Presentation/Controller/category_product_controller.dart';
import 'package:cake_home/Shared/reusable_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoryList extends ConsumerWidget {
  const CategoryList({super.key});
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final categoryState = ref.watch(categoryNotifier);
    return categoryState.when(
      data: (categoryList) {
        return SliverGrid(
          delegate: SliverChildBuilderDelegate((context, index) {
            final categoryItem = categoryList[index];
            return InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        SubCategoryPage(subCategories: categoryItem.categories),
                  ),
                );
              },
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(7),
                ),
                child: Column(
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(7),
                        child: Image.network(
                          categoryItem.image,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.broken_image);
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    ReusableText(
                      text: categoryItem.title,
                      style: Theme.of(context).textTheme.titleMedium,
                      maxLine: 1,
                    ),
                  ],
                ),
              ),
            );
          }, childCount: categoryList.length),

          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            maxCrossAxisExtent: MediaQuery.of(context).size.width <= 360
                ? MediaQuery.of(context).size.width / 3
                : MediaQuery.of(context).size.width < 600
                ? MediaQuery.of(context).size.width / 4
                : MediaQuery.of(context).size.width / 5,

            childAspectRatio: 0.8,
            mainAxisSpacing: 2,
            crossAxisSpacing: 2.5,
          ),
        );
      },

      loading: () => const SliverToBoxAdapter(
        child: Center(child: CircularProgressIndicator()),
      ),

      error: (error, stackTrace) =>
          SliverToBoxAdapter(child: Center(child: Text(error.toString()))),
    );
  }
}
