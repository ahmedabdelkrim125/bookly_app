import 'package:bookly/core/utils/assets.dart';
import 'package:flutter/material.dart';

class CustomeBookItem extends StatelessWidget {
  const CustomeBookItem({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 2.6 / 4,
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          image: DecorationImage(
            fit: BoxFit.fill,
            image: AssetImage(
              Assets.image,
            ),
          ),
        ),
      ),
    );
  }
}
