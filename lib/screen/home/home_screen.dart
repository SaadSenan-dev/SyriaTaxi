import 'package:ex_3/screen/map/map.dart';
import 'package:ex_3/widgets/appbar/app_bar.dart';
import 'package:ex_3/widgets/bottombar/bottom_bar.dart';
import 'package:ex_3/widgets/sidebar/side_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: SideBar(),
      body: Column(
        children: [
          const SizedBox(height: 30),
          CustomAppBar(),
          Expanded(child: MapScreen()),
          BottomBar(),
        ],
      ),
    );
  }
}
