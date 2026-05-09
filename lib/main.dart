import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:guitarpitch/views/main_navigation.dart';
import 'package:guitarpitch/theme/app_theme.dart';

void main() {
  runApp(ProviderScope(child: const GuitarPitchApp()));
}

class GuitarPitchApp extends StatelessWidget {
  const GuitarPitchApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'GuitarPitch',
      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,
      home: const MainNavigation(),
      debugShowCheckedModeBanner: false,
    );
  }
}
