import 'dart:convert';
import 'package:bloc/bloc.dart';
import 'package:http/http.dart' as http;
import "package:meta/meta.dart";

import '../../constants/api_constants.dart';
import '../../model/weathermodel.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial()) {
    fetchWeatherByCity(ApiConstants.defaultCity);
  }

  Future<void> fetchWeatherByCity(String city) async {
    emit(WeatherLoading());

    try {
      final url = ApiConstants.currentWeather(city);
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final weatherData = jsonDecode(response.body);

        if (weatherData.isEmpty) {
          emit(WeatherError(message: 'City not found'));
          return;
        }

        final model = WeatherModel.fromJson(weatherData);
        emit(WeatherLoaded(weather: model));
      } else {
        emit(WeatherError(message: 'Failed to load weather data'));
      }
    } catch (e) {
      emit(WeatherError(message: e.toString()));
    }
  }
}
