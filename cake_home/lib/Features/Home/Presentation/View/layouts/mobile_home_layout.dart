import 'package:cake_home/Features/Home/Presentation/View/Widgets/Banner.dart';
import 'package:cake_home/Features/Home/Presentation/View/Widgets/CategoryList.dart';
import 'package:cake_home/Features/Home/Presentation/View/Widgets/flex_text_button.dart';
import 'package:cake_home/Features/Home/Presentation/View/Widgets/search_layout.dart';
import 'package:flutter/material.dart';

class MobileHomeLayout extends StatelessWidget {
  const MobileHomeLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(child: SearchLayout()),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(child: BannerLayout()),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(
            child: FlexTextButton(onPressed: () {}, text: ['Category', 'More']),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          CategoryList(),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          SliverToBoxAdapter(
            child: FlexTextButton(onPressed: () {}, text: ['Popular', 'More']),
          ),
          SliverToBoxAdapter(child: SizedBox(height: 10)),
          /*
          TrandingItem(),
          */
        ],
      ),
    );
  }
}
