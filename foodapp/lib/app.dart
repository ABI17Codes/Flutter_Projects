import 'package:flutter/material.dart';
import 'package:foodapp/config/router/router.dart';

class FoodApp extends StatelessWidget {
  const FoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: AppRouter.welcome,
      onGenerateRoute: AppRouter.generateRoute,      
    );
  }
}
