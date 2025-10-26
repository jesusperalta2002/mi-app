// Importamos el paquete principal de Flutter
import 'package:flutter/material.dart';
import 'home_screen.dart';

// Punto de entrada principal de la aplicación
void main() {
  // runApp inicializa y ejecuta la aplicación
  runApp(const MyApp());
}

// Clase principal de la aplicación, que extiende StatelessWidget (no tiene estado)
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // MaterialApp define la estructura básica de una app en Flutter
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mi Primera App Flutter',
      theme: ThemeData(primarySwatch: Colors.blue,),
      home: const HomeScreen(), // Pantalla principal
    ); // MaterialApp
  }
}