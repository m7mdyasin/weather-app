import 'dart:developer';

import 'package:dio/dio.dart';
import 'package:weather_app/models/weather_model.dart';

class WeatherService {
  final Dio dio = Dio();
  final String apiKey = 'f1fb884f9d4746bb95d02502251601';
  final String baseUrl = 'http://api.weatherapi.com/v1';

  Future<WeatherModel?> getCurrentWeather({required String country}) async {
    try {
      Response response = await dio.get(
        '$baseUrl/forecast.json?Key=$apiKey&q=$country&days=1&aqi=no&alerts=no',
      );
      log("✅ الطقس في $country: ${response.data}");
      WeatherModel weatherModel = WeatherModel.fromjson(response.data);
      return weatherModel;
    } on DioException catch (e) {
      final String errorMessage =
          e.response?.data['error']['message'] ?? 'حدث خطأ غير معروف';
      log("❌ حدث خطأ أثناء جلب بيانات الطقس: $e");
      throw Exception(errorMessage);
    } catch (e) {
      log("❌ حدث خطأ غير معروف: $e");
      throw Exception('حدث خطأ غير معروف');
    }
  }
}

// class ApiService {
//   final Dio _dio = Dio();
//   final String _apiKey = '2027dacda5474f6d8d3132404253006'; // 🔐 حط مفتاحك هنا

//   /// استدعاء بيانات الطقس لدولة معينة
//   Future<Map<String, dynamic>?> fetchWeatherByCountry(String country) async {
//     try {
//       final response = await _dio.get(
//         'http://api.weatherapi.com/v1/current.json',
//         queryParameters: {'key': _apiKey, 'q': country},
//
//       );

//       print("✅ الطقس في $country: ${response.data}");
//       return response.data;
//     } catch (e) {
//       print("❌ حصل خطأ أثناء تحميل بيانات الطقس: $e");
//       return null;
//     }
//   }

//   void sendCountry(String country) {}
// }
