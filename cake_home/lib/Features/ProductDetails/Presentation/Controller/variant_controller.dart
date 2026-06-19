import 'package:cake_home/Features/Home/Domain/entities/product_variant.dart';
import 'package:cake_home/Features/ProductDetails/Presentation/Controller/variant_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RatingUpdateNotifier extends StateNotifier<double> {
  RatingUpdateNotifier() : super(0);
  void updateRating(dynamic stars) {
    state = stars;
  }
}

final ratingNotifier = StateNotifierProvider<RatingUpdateNotifier, double>(
  (ref) => RatingUpdateNotifier(),
);

final cartProvider = StateProvider<int>((ref) => 0);

// size tap update
class VariantController extends StateNotifier<VariantState> {
  // setting first variants from productVarientEntity using copywith
  VariantController(List<ProductVariantEntity> variants)
    : super(
        VariantState(
          // Assign selected variants first id value
          selectedVariant: variants.isNotEmpty ? variants.first : null,
        ),
      );
  // if it is called, it will assign new variant value passed by UI to selectedVariant
  void selectedVariant(ProductVariantEntity variant) {
    state = state.copyWith(selectedVariant: variant);
  }

  // Confirms button tap and selected variant is equal or not using id
  bool isSelected(int id) {
    return state.selectedVariant?.id == id;
  }
}

/* .family is  way to handle the data very effeciently. It takes external paramerter from
outside and return separate provider instance(state) for each data so that our data does 
not shared  to each other. E.g

final userProvider = FutureProvider.family<User, int>((ref, userId) async {
  return fetchUserFromApi(userId);
});
 In above code, .family takes external parameter  as userId and return user data base on id.
 For each id data,family creates separate provider instance(state) to return ui so that data
 does not mix to each other.
*/
final varientControllerProvider =
    StateNotifierProvider.family<
      VariantController,
      VariantState,
      List<ProductVariantEntity>
    >((ref, varient) {
      return VariantController(varient);
    });
