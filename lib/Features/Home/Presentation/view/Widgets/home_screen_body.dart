import 'package:bookly/core/utils/style.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/best_seller_listview.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/custom_app_bar.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/featured_books_listview.dart';
import 'package:flutter/material.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const CustomAppBar(),
        body: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: FeaturedBooksListView(),
              ),
            ),
            SliverToBoxAdapter(
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 23, vertical: 20),
                child: Text(
                  'Best Seller',
                  textAlign: TextAlign.start,
                  style: Style.titleMedim,
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) => BestSellerListView(),
                childCount: 10,
              ),
            )
          ],
        ));
  }
}
