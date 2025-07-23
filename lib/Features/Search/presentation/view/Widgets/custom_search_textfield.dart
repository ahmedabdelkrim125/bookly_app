import 'package:bookly/core/utils/assets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

class CustomSearchTextField extends StatelessWidget {
  const CustomSearchTextField({super.key});

  @override
  Widget build(BuildContext context) {
    var buildoutlineInputBorder = OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(
        color: Colors.white,
      ),
    );
    return TextField(
      decoration: InputDecoration(
        enabledBorder: buildoutlineInputBorder,
        focusedBorder: buildoutlineInputBorder,
        hintText: 'Search',
        suffixIcon: IconButton(
          onPressed: () {},
          icon: SvgPicture.asset(
            Assets.iconSearch,
            height: 22.sp,
            width: 22.sp,
          ),
        ),
      ),
    );
  }
}
