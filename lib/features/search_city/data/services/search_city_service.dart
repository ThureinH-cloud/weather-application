import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:weather_app/common/url_const.dart';
import 'package:weather_app/features/search_city/data/models/city_search_model.dart';

class SearchCityService {
  final Dio _dio = GetIt.I.get<Dio>();
  Future<CitySearchModel> searchCities(String name) async {
    final response = await _dio.get(
      UrlConst.search,
      queryParameters: {"name": name},
    );
    return CitySearchModel.fromJson(response.data);
  }
}
