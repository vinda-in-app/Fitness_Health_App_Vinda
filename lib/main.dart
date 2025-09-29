import 'package:flutter/material.dart';
import 'Pages Fitness App/registration_page.dart';
import 'Pages Fitness App/home_page.dart';
import 'Pages Fitness App/diet_page.dart';
import 'Pages Fitness App/exercise_page.dart';
import 'Pages Fitness App/medical_page.dart';
import 'Pages Fitness App/yoga_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Registration & Home',
      theme: ThemeData(
        primarySwatch: Colors.purple,
      ),

      // rute awal
      initialRoute: '/register',
      routes: {
        '/register': (context) => const RegisterPage(),
        '/home': (context) {
          final args = ModalRoute.of(context)!.settings.arguments;
          if (args is RegistrationData) {
            return HomePage(userName: args.name);
          }
          return const HomePage(userName: "Guest"); // fallback
        },
        '/dietplan': (context) => const DietPlanPage(),
        '/exercise': (context) => ExercisePage(),
        '/medical': (context) => const MedicalPage(),
        '/yoga': (context) => const YogaPage(),
      },
    );
  }
}
