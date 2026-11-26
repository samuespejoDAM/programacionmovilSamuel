
import 'package:flutter/material.dart';
import 'screens.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Actividad 1',
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
        ),
        textTheme: const TextTheme(
          bodyMedium: TextStyle(
            fontSize: 16,
            color: Colors.black,
          ),
        ),
      ),

      initialRoute: '/',
      routes: {
        '/': (context) => const HomeScreen(),
        '/pantalla1': (context) => const Pantalla1(),
        '/pantalla2': (context) => const Pantalla2(),
        '/pantalla3': (context) => const Pantalla3(),
        '/pantalla4': (context) => const Pantalla4(),
        '/pantalla5': (context) => const Pantalla5(),
        '/pantalla6': (context) => const Pantalla6(),
        '/pantalla7': (context) => const Pantalla7(),
        '/pantalla8': (context) => const Pantalla8(),
        '/pantalla9': (context) => const Pantalla9(),
        '/pantalla10': (context) => const Pantalla10(),
        '/pantalla11': (context) => const Pantalla11(),
        '/pantalla12': (context) => const Pantalla12(),
        '/pantalla13': (context) => const Pantalla13(),

      },
    );
  }
}
