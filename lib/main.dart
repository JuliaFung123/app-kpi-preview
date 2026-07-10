import 'package:app_remake/screens/home_screen.dart';
import 'package:app_remake/theme/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const AppRemake());
}

class AppRemake extends StatelessWidget {
  const AppRemake({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Remake — Material 3',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: ThemeMode.system,
      home: const HomeScreen(),
    );
  }
}
