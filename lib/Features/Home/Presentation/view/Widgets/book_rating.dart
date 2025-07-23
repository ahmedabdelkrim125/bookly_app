import 'package:bookly/constant.dart';
import 'package:bookly/core/utils/style.dart';
import 'package:bookly/core/utils/theme_color.dart';
import 'package:flutter/material.dart';

class BookRating extends StatelessWidget {
  const BookRating(
      {super.key, this.mainAxisAlignment = MainAxisAlignment.start});
  final MainAxisAlignment mainAxisAlignment;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: mainAxisAlignment,
      children: [
        Icon(
          Icons.star,
          color: ThemeColor.iconColor,
        ),
        SizedBox(
          width: 6.3,
        ),
        Text(
          '4.8',
          style: Style.textStyle16.copyWith(
            fontFamily: kMontserratMedium,
          ),
        ),
        SizedBox(
          width: 9,
        ),
        Text(
          '(2390)',
          style: Style.textStyle14.copyWith(
            fontFamily: kGTSectraFineRegular,
            color: ThemeColor.secondaryColor,
          ),
        ),
      ],
    );
  }
}
