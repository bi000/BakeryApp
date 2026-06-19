class CardSizeConfig {
  final double w;

  CardSizeConfig(this.w);

  bool get isTablet => w > 600;

  double get padding => w * 0.025;
  double get radius => 18;

  double get title => isTablet ? 18 : w * 0.035;
  double get price => isTablet ? 16 : w * 0.032;
  double get desc => isTablet ? 14 : w * 0.028;
}
