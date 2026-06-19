import 'package:flutter/widgets.dart';

class DrawerMenuModel {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  DrawerMenuModel({
    required this.title,
    required this.icon,
    required this.onTap,
  });
}
