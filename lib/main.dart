import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Favorite Movies',
      // Mengatur mode tema sesuai sistem (otomatis mengikuti light/dark HP)
      themeMode: ThemeMode.system,

      // 🌞 Tema Terang
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          brightness: Brightness.light, // brightness sesuai ColorScheme
        ),
        useMaterial3: true,
      ),

      // 🌙 Tema Gelap
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blueAccent,
          brightness: Brightness.dark, // brightness sesuai ColorScheme
        ),
        useMaterial3: true,
      ),

      // Halaman utama aplikasi
      home: const HomePage(),
    );
  }
}
