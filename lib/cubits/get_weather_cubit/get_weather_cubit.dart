import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:weather_app/cubits/get_weather_cubit/get_weather_state.dart';
import 'package:weather_app/models/weather_model.dart';

import '../../service/api.dart';

class GetWeatherCubit extends Cubit<WeatherState> {
  GetWeatherCubit() : super(WeatherInitialstate());
  late WeatherModel weatherModel;
  Future<void> getWeather({required String country}) async {
    try {
      WeatherModel? fetchedWeather = await WeatherService().getCurrentWeather(
        country: country,
      );
      weatherModel = fetchedWeather!;
      emit(WeatherLoadedState(weatherModel));
    } catch (e) {
      emit(WeatherInitialstate());
      //emit(WeatherFaliureState());
    }
  }
}
