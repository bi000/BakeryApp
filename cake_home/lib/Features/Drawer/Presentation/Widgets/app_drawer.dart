import 'package:cake_home/Features/Authentication/Login/Presentation/Controller/state_controller.dart';
import 'package:cake_home/Features/Drawer/Presentation/Models/drawer_model.dart';
import 'package:cake_home/Features/Drawer/Presentation/Widgets/drawer_header.dart';
import 'package:cake_home/Features/Drawer/Presentation/Widgets/drawer_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.listen(AuthNotifierProvider, (previous, next) {
      if (next.value == false) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Log out successful')));
        Navigator.pop(context);
      }
    });
    final menus = [
      DrawerMenuModel(title: "Home", icon: Icons.home_outlined, onTap: () {}),
      DrawerMenuModel(
        title: "Profile",
        icon: Icons.person_outline,
        onTap: () {},
      ),
      DrawerMenuModel(
        title: "My Order",
        icon: Icons.person_outline,
        onTap: () {},
      ),
      DrawerMenuModel(
        title: "History",
        icon: Icons.history_outlined,
        onTap: () {},
      ),
      DrawerMenuModel(
        title: "Settings",
        icon: Icons.settings_outlined,
        onTap: () {},
      ),
    ];

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            const DrawerHeaderWidget(
              name: "John Doe",
              email: "john@example.com",
            ),
            Expanded(
              child: ListView.separated(
                itemCount: menus.length,
                separatorBuilder: (_, _) => const Divider(height: 1),
                itemBuilder: (context, index) {
                  final menu = menus[index];
                  return DrawerItemWidget(
                    title: menu.title,
                    icon: menu.icon,
                    onTap: menu.onTap,
                  );
                },
              ),
            ),
            const Divider(),
            DrawerItemWidget(
              title: "Logout",
              icon: Icons.logout,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return AlertDialog(
                      content: Text('Are you sure you want to log out!'),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          child: Text('Cancel'),
                        ),
                        TextButton(
                          onPressed: () async {
                            await ref
                                .read(AuthNotifierProvider.notifier)
                                .logout();
                          },
                          child: Text('Yes'),
                        ),
                      ],
                    );
                  },
                );
              },
            ),

            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
