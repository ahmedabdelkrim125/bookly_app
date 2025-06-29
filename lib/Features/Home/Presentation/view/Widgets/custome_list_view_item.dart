import 'package:flutter/material.dart';

class CustomeListViewItem extends StatelessWidget {
  const CustomeListViewItem({super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadiusGeometry.circular(18),
      child: Image.network(
        'https://books.google.com/books/content?id=OuW5dC2O99AC&printsec=frontcover&img=1&zoom=5&edge=curl&source=gbs_api',
      ),
    );
  }
}
