import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:project/cubit/weathercubit/weather_cubit.dart';
import 'package:project/pages/home_page.dart';
// import 'package:weather_app/models/weather_model.dart';
// import 'package:weather_app/pages/home_page.dart';
// import 'package:weather_app/providers/weather_provider.dart';

void main() {
  runApp(
    BlocProvider(create: (context) => WeatherCubit(), child: WeatherApp()),
  );
}

class WeatherApp extends StatelessWidget {
  const WeatherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData(
        primarySwatch:
            BlocProvider.of<WeatherCubit>(context).weatherModel == null
            ? Colors.blue
            : BlocProvider.of<WeatherCubit>(
                context,
              ).weatherModel!.getThemeColor(),
      ),
      home: HomePage(),
    );
  }
}
