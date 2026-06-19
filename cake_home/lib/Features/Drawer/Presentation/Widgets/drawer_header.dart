import 'package:flutter/material.dart';

class DrawerHeaderWidget extends StatelessWidget {
  final String name;
  final String email;

  const DrawerHeaderWidget({
    super.key,
    required this.name,
    required this.email,
  });

  @override
  Widget build(BuildContext context) {
    return UserAccountsDrawerHeader(
      decoration: const BoxDecoration(color: Color(0xFF4A3A3A)),
      accountName: Text(name),
      accountEmail: Text(email),
      currentAccountPicture: const CircleAvatar(
        child: Icon(Icons.person, size: 40),
      ),
    );
  }
}
