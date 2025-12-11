import 'package:flutter/material.dart';

import '../models/forecast_model.dart';
import '../utils/date_formatter.dart';

class ForecastScreen extends StatelessWidget {
  final List<ForecastModel> forecasts;

  const ForecastScreen({super.key, required this.forecasts});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Forecast')),
      body: ListView.builder(
        itemCount: forecasts.length,
        itemBuilder: (context, index) {
          final f = forecasts[index];
          return ListTile(
            title: Text(DateFormatter.full(f.dateTime)),
            subtitle: Text(f.description),
            trailing: Text('${f.temperature.round()}°'),
          );
        },
      ),
    );
  }
}