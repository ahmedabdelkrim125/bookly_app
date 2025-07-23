import 'package:bookly/constant.dart';
import 'package:bookly/core/utils/style.dart';
import 'package:bookly/core/utils/theme_color.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/book_rating.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/books_action.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/custome_book_item.dart';
import 'package:flutter/material.dart';

class BookDetailsSection extends StatelessWidget {
  const BookDetailsSection({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30),
          child: Column(
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: width * .2),
                child: CustomeBookItem(),
              ),
              const SizedBox(height: 43),
              Text(
                'The Jungle Book',
                style: Style.textStyle30,
              ),
              const SizedBox(height: 4),
              Text(
                'Rudyard Kipling',
                style: Style.textStyle18.copyWith(
                  fontFamily: kMontserratMedium,
                  color: ThemeColor.secondaryColor,
                ),
              ),
              const SizedBox(height: 18),
              const BookRating(
                mainAxisAlignment: MainAxisAlignment.center,
              ),
              const SizedBox(height: 37),
              booksAction(),
            ],
          ),
        ),
      ],
    );
  }
}
