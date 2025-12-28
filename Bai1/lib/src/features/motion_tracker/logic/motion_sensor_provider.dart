import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class MotionSensorProvider extends ChangeNotifier {
  int _count = 0;
  int get count => _count;

  StreamSubscription<UserAccelerometerEvent>? _subscription;

  // Threshold for detecting a "Jump" or "Shake"
  // UserAccelerometer removes gravity, so resting is (0,0,0).
  // Strong movement usually exceeds 10-15 m/s^2.
  final double _threshold = 15.0;

  // Cooldown to prevent double counting effectively
  DateTime? _lastEventTime;
  final Duration _cooldown = const Duration(milliseconds: 500);

  double _currentMagnitude = 0.0;
  double get currentMagnitude => _currentMagnitude;

  void startTracking() {
    if (_subscription != null) return;

    _subscription = userAccelerometerEvents.listen((event) {
      double x = event.x;
      double y = event.y;
      double z = event.z;

      // Calculate magnitude
      _currentMagnitude = sqrt(x * x + y * y + z * z);

      // Peak Detection
      if (_currentMagnitude > _threshold) {
        final now = DateTime.now();
        if (_lastEventTime == null ||
            now.difference(_lastEventTime!) > _cooldown) {
          _count++;
          _lastEventTime = now;
          notifyListeners();
        }
      }
      // Notify for real-time visualization (optional, maybe throttle this if too frequent)
      // notifyListeners();
    });
  }

  void stopTracking() {
    _subscription?.cancel();
    _subscription = null;
  }

  void resetCount() {
    _count = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    stopTracking();
    super.dispose();
  }
}
