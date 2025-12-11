import 'package:flutter/material.dart';

IconData getWeatherIcon(String mainCondition) {
  switch (mainCondition.toLowerCase()) {
    case 'clear':
      return Icons.wb_sunny;
    case 'clouds':
      return Icons.cloud;
    case 'rain':
    case 'drizzle':
      return Icons.beach_access;
    case 'thunderstorm':
      return Icons.flash_on;
    case 'snow':
      return Icons.ac_unit;
    default:
      return Icons.wb_cloudy;
  }
}