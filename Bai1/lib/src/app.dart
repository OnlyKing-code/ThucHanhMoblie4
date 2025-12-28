import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'core/theme/app_theme.dart';
import 'features/motion_tracker/logic/motion_sensor_provider.dart';
import 'features/motion_tracker/ui/motion_tracker_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => MotionSensorProvider()..startTracking(),
        ),
      ],
      child: MaterialApp(
        title: 'Motion Tracker',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        home: const MotionTrackerScreen(),
      ),
    );
  }
}
