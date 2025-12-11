import 'package:flutter/material.dart';

import '../models/forecast_model.dart';
import '../utils/date_formatter.dart';

class DailyForecastSection extends StatelessWidget {
  final List<ForecastModel> forecasts;

  const DailyForecastSection({super.key, required this.forecasts});

  @override
  Widget build(BuildContext context) {
    if (forecasts.isEmpty) return const SizedBox.shrink();

    // Đơn giản: lấy mỗi 8 item (24h) làm 1 ngày
    final days = <ForecastModel>[];
    for (int i = 0; i < forecasts.length; i += 8) {
      days.add(forecasts[i]);
    }

    return Column(
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              '5-day forecast',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        ...days.map((f) {
          return ListTile(
            leading: Text(
              DateFormatter.dayOfWeek(f.dateTime),
              style: const TextStyle(fontSize: 14),
            ),
            trailing: Text(
              '${f.tempMin.round()}° / ${f.tempMax.round()}°',
              style: const TextStyle(fontSize: 14),
            ),
            subtitle: Text(f.description),
          );
        }).toList(),
      ],
    );
  }
}