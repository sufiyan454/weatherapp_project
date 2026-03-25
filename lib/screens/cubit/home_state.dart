part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeInitial extends HomeState {}

class WeatherInitial extends HomeState {}

class WeatherLoading extends HomeState {}

class WeatherLoaded extends HomeState {
  final WeatherModel weather;

  WeatherLoaded({required this.weather});
}

class WeatherError extends HomeState {
  final String message;

  WeatherError({required this.message});
}