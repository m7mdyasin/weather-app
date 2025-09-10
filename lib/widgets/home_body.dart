import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_cubit.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_state.dart';
import 'package:weather_app/widgets/show_search.dart';
import 'package:weather_app/widgets/weather_info_body.dart';
import 'package:weather_app/widgets/no_weather_body.dart';

class HomeBody extends StatefulWidget {
  const HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  bool showSearch = false;
  final TextEditingController searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        BlocBuilder<GetWeatherCubit, WeatherState>(
          builder: (context, state) {
            Widget mainContent;
            if (state is WeatherInitialstate) {
              mainContent = const NoWeatherBody();
            } else if (state is WeatherLoadedState) {
              mainContent = WeatherInfoBody();
            } else if (state is WeatherFaliureState) {
              mainContent = const Center(
                child: Text(
                  'حدث خطأ أثناء جلب البيانات',
                  style: TextStyle(color: Colors.red, fontSize: 18),
                ),
              );
            } else {
              mainContent = const SizedBox.expand(
                child: Center(child: CircularProgressIndicator()),
              );
            }
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: mainContent,
            );
          },
        ),
        SlideSearchBar(
          onCountrySelected: (country) async {
            var getWeatherCubit = BlocProvider.of<GetWeatherCubit>(context);
            getWeatherCubit.getWeather(country: country);
          },
          show: showSearch,
          controller: searchController,
          onClose: () {
            setState(() {
              showSearch = false;
            });
            searchController.clear();
            FocusScope.of(context).unfocus();
          },
        ),
        Positioned(
          top: 0,
          right: 0,
          child: IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            tooltip: 'بحث',
            onPressed: () {
              setState(() {
                showSearch = true;
              });
            },
          ),
        ),
      ],
    );
  }
}
