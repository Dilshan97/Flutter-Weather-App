import 'package:bloc/bloc.dart';
import 'package:flutter_weather_app/common/constants.dart';
import 'package:meta/meta.dart';
import 'package:weather/weather.dart';
import 'package:geolocator/geolocator.dart';

part 'weather_bloc_event.dart';
part 'weather_bloc_state.dart';

class WeatherBlocBloc extends Bloc<WeatherBlocEvent, WeatherBlocState> {
  WeatherBlocBloc() : super(WeatherBlocInitial()) {
    on<FetchWeather>((event, emit) async {
      
      emit(WeatherBlocLoading());

      try {
        WeatherFactory weatherFactory = WeatherFactory(API_KEY, language: Language.ENGLISH);

        Weather weather = await weatherFactory.currentWeatherByLocation(event.position.latitude,event.position.longitude);

        emit(WeatherBlocSuccess(weather));
      } catch (e) {
        emit(WeatherBlocFailure());
      }
    });
  }
}
