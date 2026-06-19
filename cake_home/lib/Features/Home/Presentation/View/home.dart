import 'package:cake_home/Core/screenBreakpoint/screen_breakpoints.dart';
import 'package:cake_home/Features/Drawer/Presentation/Widgets/app_drawer.dart';
import 'package:cake_home/Features/Home/Presentation/View/layouts/desktop_home_layout.dart';
import 'package:cake_home/Features/Home/Presentation/View/layouts/mobile_home_layout.dart';
import 'package:cake_home/Features/Home/Presentation/View/layouts/tablet_home_layout.dart';
import 'package:cake_home/Shared/Cart.dart';
import 'package:flutter/material.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Good Morning!',
          style: TextStyle(
            color: const Color(0xFF4A3A3A),
            fontFamily: 'Poppins',
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        actions: [Cart()],
      ),
      drawer: const AppDrawer(),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final width = constraints.maxWidth;
            if (ScreenBreakpoints.mobile(width)) {
              return MobileHomeLayout();
            }
            if (ScreenBreakpoints.Tablet(width)) {
              return TabletHomeLayout();
            }
            return DesktopHomeLayout();
          },
        ),
      ),
    );
  }
}
