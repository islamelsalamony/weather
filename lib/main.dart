import 'dart:ffi';

import 'package:dio/dio.dart' show Dio;
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocProvider;
import 'package:weather_project/counter.dart';
import 'package:weather_project/cubit/counter_cubit.dart';
import 'package:weather_project/cubit/weather_cubit/weather_cubit.dart' show WeatherCubit;
import 'package:weather_project/data/services/api_services.dart' show ApiService;
import 'package:weather_project/presentation/screens/home_screen.dart' show HomeScreen;

void main() {
  runApp(WeatherApp());
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => WeatherCubit(ApiService(Dio())),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: HomeScreen(),
      ),
    );
  }
}
