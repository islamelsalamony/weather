import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart' show Dio;
import 'package:meta/meta.dart';
import 'package:weather_project/data/model/weather_model.dart' show WeatherModel;
import 'package:weather_project/data/services/api_services.dart' show ApiService;

part 'weather_state.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit(this.apiService) : super(WeatherInitial());
  ApiService apiService ;
  WeatherModel ? weatherModel ;
  String ? cityName ;

  getWeather ({required String cityName}) async {
    try {
      emit(WeatherLoading());
      weatherModel= await apiService.getWeatherData(cityName: cityName);
      emit(WeatherSuccess(weatherModel: weatherModel!));
    } catch (e) {
      emit(WeatherError(errorMessage: e.toString()));
    }

  }
}

