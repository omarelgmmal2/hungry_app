import 'package:flutter/material.dart';
import 'package:hungry/core/utils/spacing.dart';
import 'package:hungry/features/home/pages/main/ui/widget/custom_categories.dart';
import 'package:hungry/features/home/pages/main/ui/widget/custom_products.dart';
import 'package:hungry/features/home/pages/main/ui/widget/custom_search_input.dart';
import 'package:hungry/features/home/pages/main/ui/widget/custom_top_section_text_and_image.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: verticalSpace(50)),
            SliverToBoxAdapter(child: CustomTopSectionTextAndImage()),
            SliverToBoxAdapter(child: CustomSearchInput()),
            SliverToBoxAdapter(child: CustomCategories()),
            SliverToBoxAdapter(child: verticalSpace(41)),
            SliverToBoxAdapter(child: CustomProducts()),
          ],
        ),
      ),
    );
  }
}
