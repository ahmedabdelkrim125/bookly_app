import 'package:bookly/constant.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AnimatedText extends StatelessWidget {
  final Animation<Offset> animation;

  const AnimatedText({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: animation,
      child: Text(
        'Read Free Books',
        textAlign: TextAlign.center,
        style: TextStyle(
          fontSize: 20.sp,
          fontFamily: kNotoNastaliqUrdu,
        ),
      ),
    );
  }
}
