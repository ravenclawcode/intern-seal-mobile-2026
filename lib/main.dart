import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:seal_project/providers/starwars_provider.dart';
import 'package:seal_project/screens/starwars_screen.dart';
import 'package:seal_project/utils/app_theme.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [ChangeNotifierProvider(create: (_) => StarWarsProvider())],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: StarWarsScreen(),
    );
  }
}
