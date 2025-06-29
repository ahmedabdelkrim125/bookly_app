import 'package:bookly/features/home/Presentation/view/Widgets/custom_app_bar.dart';
import 'package:bookly/features/home/Presentation/view/Widgets/custome_list_view_item.dart';
import 'package:flutter/material.dart';

class HomeScreenBody extends StatelessWidget {
  const HomeScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Column(
        children: [
          CustomeListViewItem(),
        ],
      ),
    );
  }
}

