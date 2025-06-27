import 'package:bookly/core/utils/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

class _SplashScreenBodyState extends State<SplashScreenBody> with SingleTickerProviderStateMixin {
  late AnimationController animationController;
  late Animation<Offset> slidingTextAnimation;
  late Animation<Offset> slidingAninmation;
  @override
  @override
  void initState() {
    super.initState();
    animationController = AnimationController(
      vsync: this,
      duration: Duration(
        milliseconds: 1500,
      ),
    );
    slidingAninmation = Tween<Offset>(
      begin: Offset(-2.0, 0),
      end: Offset(0, 0),
    ).animate(
      CurvedAnimation(
        parent: animationController,
        curve: Curves.easeOut,
      ),
    );
    slidingTextAnimation = Tween<Offset>(
      begin: Offset(2.0, 0),
      end: Offset(0, 0),
    ).animate(CurvedAnimation(
      parent: animationController,
      curve: Curves.easeOut,
    ));
    animationController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20.sp,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SlideTransition(
          position: slidingAninmation,
          child: SvgPicture.asset(
            Assets.logo,
            height: 50.h,
            width: 50.w,
          ),
        ),
        SlideTransition(
          position: slidingTextAnimation,
          child: Text(
            'Read Free Books',
            style: TextStyle(
              fontSize: 20.sp,
              fontFamily: 'NotoNastaliqUrdu',
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }

  @override
  void dispose() {
    animationController.dispose(); // مهم جدًا لتوفير الذاكرة
    super.dispose();
  }
}
