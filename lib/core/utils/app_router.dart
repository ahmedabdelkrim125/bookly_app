import 'package:bookly/features/Search/presentation/view/search_screen.dart';
import 'package:bookly/features/home/Presentation/view/book_details_view.dart';
import 'package:bookly/features/home/Presentation/view/home_screen.dart';
import 'package:bookly/features/splash/Presentation/views/splash_screen.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

abstract class AppRouter {
  static String kHome = '/home'; //Home Screen
  static String kBookDetails = '/bookDetails'; //BookDetails Screen
  static String kSearch = '/Search'; //Search Screen

  static final GoRouter router = GoRouter(
    routes: <RouteBase>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const SplashScreen();
        },
      ),
      GoRoute(
        path: kHome,
        builder: (context, state) {
          return const HomeScreen();
        },
      ),
      GoRoute(
        path: kBookDetails,
        builder: (context, state) {
          return const BookDetailsView();
        },
      ),
      GoRoute(
        path: kSearch,
        builder: (context, state) {
          return const SearchScreen();
        },
      ),
    ],
  );
}
