import 'package:weather_app/models/weather_model.dart';

class WeatherInitialstate extends WeatherState {}

class WeatherLoadedState extends WeatherState {
  WeatherModel weatherModel;
  WeatherLoadedState(this.weatherModel);
}

class WeatherFaliureState extends WeatherState {}

class WeatherState {}
