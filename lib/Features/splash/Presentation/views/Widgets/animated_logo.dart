import 'package:bookly/core/utils/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class AnimatedLogo extends StatelessWidget {
  final Animation<Offset> animation;

  const AnimatedLogo({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: animation,
      child: SvgPicture.asset(
        Assets.logo,
        height: 50.h,
        width: 50.w,
      ),
    );
  }
}
