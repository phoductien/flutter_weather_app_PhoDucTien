import 'package:flutter/material.dart';

import '../services/location_service.dart';

class LocationProvider extends ChangeNotifier {
  final LocationService _locationService;

  String _currentCity = 'Ho Chi Minh City';

  LocationProvider(this._locationService);

  String get currentCity => _currentCity;

  Future<void> detectCurrentCity() async {
    try {
      final pos = await _locationService.getCurrentLocation();
      final city = await _locationService.getCityName(pos.latitude, pos.longitude);
      _currentCity = city;
      notifyListeners();
    } catch (_) {
    }
  }

  void setCity(String city) {
    _currentCity = city;
    notifyListeners();
  }
}