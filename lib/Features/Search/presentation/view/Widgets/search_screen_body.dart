import 'package:bookly/core/utils/style.dart';
import 'package:bookly/features/Search/presentation/view/Widgets/custom_search_textfield.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/best_seller_listview_itme.dart';
import 'package:flutter/material.dart';

class SearchScreenBody extends StatelessWidget {
  const SearchScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10),
          child: CustomSearchTextField(),
        ),
        const SizedBox(
          height: 16,
        ),
        Align(
          alignment: Alignment.centerLeft,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            child: Text(
              'Search Result',
              textAlign: TextAlign.start,
              style: Style.titleMedim,
            ),
          ),
        ),
        const SizedBox(
          height: 16,
        ),
        Expanded(
          child: SearchResultListView(),
        )
      ],
    );
  }
}

class SearchResultListView extends StatelessWidget {
  const SearchResultListView({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemCount: 10,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
          child: BestSellerListViewItem(),
        );
      },
    );
  }
}
