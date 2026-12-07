import 'package:flutter/material.dart';
import 'cores.dart';
import 'telas/tela_login.dart';

void main() {
  runApp(const AgendaApp());
}

class AgendaApp extends StatelessWidget {
  const AgendaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Agenda de Tarefas',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: const ColorScheme.dark(
          primary: neon,
          onPrimary: Colors.black,
          secondary: neon,
          onSecondary: Colors.black,
          surface: painel,
        ),
        scaffoldBackgroundColor: preto,
        // tudo quadrado, sem borda arredondada
        inputDecorationTheme: const InputDecorationTheme(
          filled: true,
          fillColor: campo,
          isDense: true,
          border: OutlineInputBorder(borderRadius: BorderRadius.zero),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: Color(0xFF3A3A3A)),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.zero,
            borderSide: BorderSide(color: neon, width: 2),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: neon,
            foregroundColor: Colors.black,
            shape: const RoundedRectangleBorder(),
            minimumSize: const Size(double.infinity, 46),
            textStyle:
                const TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1),
          ),
        ),
        textButtonTheme: TextButtonThemeData(
          style: TextButton.styleFrom(
            foregroundColor: neon,
            shape: const RoundedRectangleBorder(),
          ),
        ),
        snackBarTheme: const SnackBarThemeData(
          backgroundColor: neon,
          contentTextStyle: TextStyle(color: Colors.black),
        ),
      ),
      home: const TelaLogin(),
    );
  }
}
