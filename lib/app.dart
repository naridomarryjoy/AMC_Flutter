import 'package:flutter/material.dart';

import 'screens/home_page.dart';
import 'constants/app_colors.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AMC App',

      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: AppColors.pastelBlue,
        colorScheme: ColorScheme.fromSeed(seedColor: AppColors.darkBlue),
      ),

      home: const HomePage(),
    );
  }
}
