import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/common/url_const.dart';
import 'package:weather_app/features/weather_details/data/model/weather_detail_model.dart';

class WeatherDetailService {
  final Dio _dio = GetIt.I.get<Dio>(instanceName: "weather");
  Future<WeatherDetailModel> getWeatherDetail({
    required num latitude,
    required num longitude,
  }) async {
    final response = await _dio.get(
      UrlConst.forecast,
      queryParameters: {
        "latitude": latitude,
        "longitude": longitude,
        "current_weather": true,
      },
    );
    return WeatherDetailModel.fromJson(response.data);
  }
}
