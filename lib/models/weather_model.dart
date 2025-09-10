class WeatherModel {
  final String cityName;
  final String temperature;
  final String condition;
  final String iconUrl;
  final String maxtemp;
  final String mintemp;
  final String date;

  WeatherModel({
    required this.maxtemp,
    required this.mintemp,
    required this.date,
    required this.cityName,
    required this.temperature,
    required this.condition,
    required this.iconUrl,
  });

  factory WeatherModel.fromjson(json) {
    return WeatherModel(
      cityName: json['location']['region'],
      temperature: json['current']['temp_c'].toString(),
      condition: json['current']['condition']['text'],
      iconUrl: 'http:${json['current']['condition']['icon']}',
      maxtemp: json['forecast']['forecastday'][0]['day']['maxtemp_c']
          .toString(),
      mintemp: json['forecast']['forecastday'][0]['day']['mintemp_c']
          .toString(),
      date: json['location']['localtime'],
    );
  }
}


 // factory WeatherModel.fromJson(Map<String, dynamic> json) {
  //   return WeatherModel(
  //     cityName: json['name'],
  //     temperature: json['main']['temp'].toString(),
  //     condition: json['weather'][0]['description'],
  //     iconUrl: 'http://openweathermap.org/img/wn/${json['weather'][0]['icon']}@2x.png',
  //   );
  // }