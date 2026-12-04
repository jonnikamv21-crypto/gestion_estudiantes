
import 'package:flutter/material.dart';
//import 'controllers/datos_personales_controller.dart';
//import 'screens/screen_datos_personales.dart';
import 'screens/estudiante_screen.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gestión de Estudiantes',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
        ),
        useMaterial3: true,
      ),
      home: const EstudianteScreen(),
    );
  }
}
