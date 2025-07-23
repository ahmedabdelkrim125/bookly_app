import 'package:bookly/constant.dart';
import 'package:bookly/core/utils/style.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/similar_books_listview.dart';
import 'package:flutter/material.dart';

class SimilarBooksSection extends StatelessWidget {
  const SimilarBooksSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Text(
            'You can also like',
            style: Style.textStyle14.copyWith(
              fontFamily: kMontserratSemiBold,
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 30),
          child: SimilarBooksListView(),
        ),
        const SizedBox(height: 40),
      ],
    );
  }
}
