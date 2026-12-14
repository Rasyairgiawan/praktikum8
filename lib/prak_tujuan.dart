import 'package:flutter/material.dart';
import 'prak_screen_arguments.dart';

class PrakTujuan extends StatelessWidget {
  const PrakTujuan({super.key});

  @override
  Widget build(BuildContext context) {
    // Casting ke model Praktikum
    final args = ModalRoute.of(context)?.settings.arguments as PrakScreenArguments;

    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Tujuan Praktikum')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(args.title, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text(args.subtitle, style: const TextStyle(fontSize: 18, fontStyle: FontStyle.italic)),
              const SizedBox(height: 10),
              Text(args.description, style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 15),
              OutlinedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Kembali ke Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}