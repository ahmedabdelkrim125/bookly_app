import 'package:bookly/core/utils/custom_button.dart';
import 'package:bookly/core/utils/style.dart';
import 'package:flutter/material.dart';

ClipRRect booksAction() {
  return ClipRRect(
    borderRadius: BorderRadiusGeometry.circular(20),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          color: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 48, vertical: 16),
          child: Text(
            '19.99€',
            style: Style.textStyle18.copyWith(
              color: Colors.black,
            ),
          ),
        ),
        customButtone()
      ],
    ),
  );
}
