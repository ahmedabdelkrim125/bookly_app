import 'package:bookly/Features/splash/Presentation/views/Widgets/animated_logo.dart';
import 'package:bookly/Features/splash/Presentation/views/Widgets/animated_text.dart';
import 'package:bookly/features/home/Presentation/view/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

class SplashScreenBody extends StatefulWidget {
  const SplashScreenBody({super.key});

  @override
  State<SplashScreenBody> createState() => _SplashScreenBodyState();
}

class _SplashScreenBodyState extends State<SplashScreenBody>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _logoSlideAnimation;
  late Animation<Offset> _textSlideAnimation;

  @override
  void initState() {
    super.initState();
    _initAnimations();
    navigateToHome();
    _controller.forward();
  }

  void _initAnimations() {
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _logoSlideAnimation = _createSlideAnimation(begin: const Offset(-2, 0));
    _textSlideAnimation = _createSlideAnimation(begin: const Offset(2, 0));
  }

  Animation<Offset> _createSlideAnimation({required Offset begin}) {
    return Tween<Offset>(
      begin: begin,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: Curves.easeOut,
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 20.sp,
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        AnimatedLogo(animation: _logoSlideAnimation),
        AnimatedText(animation: _textSlideAnimation),
      ],
    );
  }

  void navigateToHome() {
    Future.delayed(
      Duration(seconds: 4),
      () {
        Get.to(
          () => HomeScreen(),
        );
      },
    );
  }
}
