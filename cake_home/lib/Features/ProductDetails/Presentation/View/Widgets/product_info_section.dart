import 'package:cake_home/Features/ProductDetails/Presentation/Controller/variant_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_rating_bar/flutter_rating_bar.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class ProductInfoSection extends ConsumerWidget {
  final dynamic product;
  final dynamic variantsD;
  const ProductInfoSection({
    super.key,
    required this.variantsD,
    required this.product,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(varientControllerProvider(variantsD));
    final controller = ref.read(varientControllerProvider(variantsD).notifier);
    final isSelected = state.selectedVariant;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ================= PRODUCT TITLE =================
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final e in (variantsD ?? []))
              ChoiceChip(
                elevation: 2,
                selectedColor: controller.isSelected(e.id)
                    ? Colors.green[900]
                    : Color(0xFF4A3A3A),
                shadowColor: Colors.grey,
                showCheckmark: false,
                label: Text(
                  e.size.toString(),
                  style: Theme.of(
                    context,
                  ).textTheme.labelMedium!.copyWith(color: Colors.white),
                ),
                selected: true,
                onSelected: (_) {
                  controller.selectedVariant(e);
                },
              ),
          ],
        ),
        const SizedBox(height: 5),

        // ================= RATING =================
        Row(
          children: [
            Flexible(
              child: RatingBarIndicator(
                rating: 3,
                itemBuilder: (context, index) =>
                    const Icon(Icons.star, color: Color(0xFF4A3A3A)),
                itemCount: 3,
                itemSize: 18,
                direction: Axis.horizontal,
              ),
            ),
            const SizedBox(width: 8),
            const Flexible(child: Text('(4.5 ratings)')),
          ],
        ).animate().slideX(begin: -2),
        const SizedBox(height: 10),
        Text(
          product.title,
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.w900,
          ),
        ).animate().fade().slideX(begin: -0.1),
        // ================= VARIANTS (CLEAN FIX) =================
        const SizedBox(height: 8),

        // ================= VARIANT INFO =================
        Column(
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: isSelected?.is_available == true
                              ? Colors.green.withOpacity(0.1)
                              : Colors.red.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          isSelected?.is_available == true
                              ? "Available"
                              : "Out of Stock",
                          style: TextStyle(
                            color: isSelected?.is_available == true
                                ? Colors.green
                                : Colors.red,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ).animate().fade(),
                    ),
                    const SizedBox(width: 20),

                    Flexible(
                      child: Text(
                        "Stock: ${isSelected?.stock}",
                        style: theme.textTheme.bodyMedium,
                      ).animate().fade(),
                    ),
                  ],
                ),
              ],
            ),
          ],
        ),

        const SizedBox(height: 10),
        // ================= DESCRIPTION =================
        const Text(
          'Descriptions:',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 10),

        Text(
          product.desc,
          style: theme.textTheme.bodySmall,
        ).animate().fade().slideY(begin: 0.1),

        const SizedBox(height: 24),
      ],
    );
  }
}
