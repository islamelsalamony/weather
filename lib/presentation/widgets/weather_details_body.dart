import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show CircleAvatar, Colors;
import 'package:flutter_bloc/flutter_bloc.dart' show BlocProvider;import 'package:weather_project/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_project/data/model/weather_model.dart'
    show WeatherModel;

class WeatherDetailsBody extends StatelessWidget {
  final WeatherModel weatherModel;

  const WeatherDetailsBody({super.key, required this.weatherModel});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              weatherModel.getThemeColor()[500]!,
              weatherModel.getThemeColor()[100]!,
              weatherModel.getThemeColor()[300]!,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              BlocProvider.of<WeatherCubit>(context).cityName!,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Text("Updated at : ${weatherModel.time.hour.toString() } : ${weatherModel.time.minute.toString() } ", style: TextStyle(fontSize: 25)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.transparent,
                  radius: 50,
                  child: Image.asset("assets/image/sunny.png"),
                ),
                Text("${weatherModel.avgTemp.toString()}'C", style: TextStyle(fontSize: 25)),
                Column(
                  children: [
                    Text("max temp : ${weatherModel.maxTemp.toString()}'C", style: TextStyle(fontSize: 15)),
                    SizedBox(height: 5),
                    Text("min temp : ${weatherModel.minTemp.toString()}'C", style: TextStyle(fontSize: 15)),
                  ],
                ),
              ],
            ),
            Text(
              weatherModel.weatherStateName,
              style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
