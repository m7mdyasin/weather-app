import 'package:flutter/material.dart';

import 'package:weather_app/widgets/weather_app_bar.dart';
import 'package:weather_app/widgets/home_body.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: WeatherAppBar(), body: const HomeBody());
  }
}





/*
-Cubit
1-create states
2-create cubit
3-create function
4-provide cubit
5-integrate cubit
6-trigger cubit
*/