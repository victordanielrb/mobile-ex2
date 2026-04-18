import 'package:flutter/material.dart';

import 'exercicios_home_page.dart';

class ExerciciosApp extends StatelessWidget {
  const ExerciciosApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Exercicios Flutter',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const ExerciciosHomePage(),
    );
  }
}
