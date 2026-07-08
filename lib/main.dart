import 'package:flutter/material.dart';
import 'pages/tela.dart';



void main() {
  runApp(const MeuApp());
}

class MeuApp extends StatelessWidget {
  const MeuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Ícones',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
    
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 16, 9, 145),
          primary: const Color.fromARGB(255, 16, 9, 145),
        ),

    
        appBarTheme: const AppBarTheme(
          backgroundColor: Color.fromARGB(255, 16, 9, 145),
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
        ),


        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
        ),

       
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),

        useMaterial3: true,
      ),
      home: const TelaHome(),
    );
  }
}