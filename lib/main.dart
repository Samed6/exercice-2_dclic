import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'vue/endroits_interface.dart';

void main() {
  // ProviderScope est obligatoire pour que Riverpod fonctionne
  runApp(const ProviderScope(child: MonApplication()));
}

class MonApplication extends StatelessWidget {
  const MonApplication({super.key});

  @override
  Widget build(BuildContext context) {
    final couleurs = ColorScheme.fromSeed(seedColor: Colors.teal);
    const fond = Color(0xFFF4F8F7); // blanc légèrement vert

    return MaterialApp(
      title: 'Endroits favoris',
      debugShowCheckedModeBanner: false,
      // le style est défini ici une fois pour toute l'application
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: couleurs,
        scaffoldBackgroundColor: fond,
        appBarTheme: const AppBarTheme(
          backgroundColor: fond,
          scrolledUnderElevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: couleurs.outlineVariant),
          ),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: couleurs.primary,
            foregroundColor: couleurs.onPrimary,
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),
      home: const EndroitsInterface(),
    );
  }
}
