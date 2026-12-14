import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'prak_home.dart';
import 'prak_tujuan.dart';
import 'tugas_home.dart';
import 'tugas_tujuan.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: Colors.transparent),
    );
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF0081c9)),
        useMaterial3: true,
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const MenuUtama(),
        '/prak_home': (context) => const PrakHome(),
        '/prak_tujuan': (context) => const PrakTujuan(),
        '/tugas_home': (context) => const TugasHome(),
        '/tugas_tujuan': (context) => const TugasTujuan(),
      },
    );
  }
}

class MenuUtama extends StatelessWidget {
  const MenuUtama({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Menu Modul 8")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/prak_home'),
              child: const Text("Buka Praktikum (Langkah 8.2)"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/tugas_home'),
              child: const Text("Buka Tugas (API FreeToGame)"),
            ),
          ],
        ),
      ),
    );
  }
}