import 'package:bookly/Features/Home/Presentation/view_models/fetch_books/fetch_books_cubit.dart';
import 'package:bookly/Features/splash/Presentation/views/splash_screen.dart';
import 'package:bookly/core/api/dio_consumer.dart';
import 'package:bookly/core/utils/theme_color.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => FetchBooksCubit(DioConsumer(dio: Dio())),
        ),
      ],
      child: const BooklyApp(),
    ),
  );
}

class BooklyApp extends StatelessWidget {
  const BooklyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return OrientationBuilder(
          builder: (context, orientation) {
            return ScreenUtilInit(
              designSize: Size(360, 690),
              minTextAdapt: true,
              splitScreenMode: true,
              child: GetMaterialApp(
                theme: ThemeData.dark().copyWith(
                  scaffoldBackgroundColor: ThemeColor.colorPrimary,
                  appBarTheme: AppBarTheme(
                    backgroundColor: ThemeColor.colorPrimary,
                    elevation: 0,
                    systemOverlayStyle: SystemUiOverlayStyle(
                      statusBarColor: ThemeColor.colorPrimary,
                      statusBarIconBrightness: Brightness.light,
                    ),
                  ),
                ),
                debugShowCheckedModeBanner: false,
                home: SplashScreen(),
              ),
            );
          },
        );
      },
    );
  }
}
