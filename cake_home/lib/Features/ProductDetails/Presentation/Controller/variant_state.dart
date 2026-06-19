import 'package:cake_home/Features/Home/Domain/entities/product_variant.dart';

class VariantState {
  final ProductVariantEntity? selectedVariant;
  VariantState({this.selectedVariant});
  VariantState copyWith({ProductVariantEntity? selectedVariant}) {
    return VariantState(
      selectedVariant: selectedVariant ?? this.selectedVariant,
    );
  }
}
