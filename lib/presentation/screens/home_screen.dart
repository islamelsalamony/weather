import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart' show BlocBuilder;
import 'package:weather_project/cubit/weather_cubit/weather_cubit.dart';
import 'package:weather_project/presentation/screens/search_screen.dart';
import 'package:weather_project/presentation/widgets/no_data_body.dart'
    show NoDataBody;
import 'package:weather_project/presentation/widgets/weather_details_body.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<WeatherCubit, WeatherState>(
        builder: (context, state) {
          if (state is WeatherLoading) {
            return Center(child: CircularProgressIndicator());
          } else if (state is WeatherSuccess) {
            return WeatherDetailsBody(weatherModel: state.weatherModel);
          } else if (state is WeatherError) {
            return Center(child: Text(state.errorMessage));
          } else {
            return NoDataBody();
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SearchScreen()),
          );
        },
        child: Icon(Icons.search),
      ),
    );
  }
}
