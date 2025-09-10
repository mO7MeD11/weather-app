import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/cubit/weathercubit/weather_state.dart';
import 'package:project/models/weather_model.dart';
import 'package:project/services/weather_service.dart';

class WeatherCubit extends Cubit<WeatherState> {
  WeatherCubit() : super(WeatherInitial());

  WeatherService weatherService = WeatherService();
  WeatherModel? weatherModel;
  String? cityname;

  void getWeather(String city) async {
    emit(WeatherLoading());

    try {
      weatherModel = await weatherService.getWeather(cityName: city);
      emit(WeatherSuccess());
    } on Exception {
      emit(WeatherFailure());
    }
  }
}
