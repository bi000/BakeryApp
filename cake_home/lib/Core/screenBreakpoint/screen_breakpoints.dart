class ScreenBreakpoints {
  static bool mobile(double width) {
    return width < 600;
  }

  static bool Tablet(double width) {
    return width >= 600 && width < 1200;
  }

  static bool Desktop(double width) {
    return width >= 1200;
  }
}
