import 'package:flutter/material.dart';
import 'prak_screen_arguments.dart';

class PrakHome extends StatelessWidget {
  const PrakHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Halaman Home Praktikum')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Ini halaman Home', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 15),
            OutlinedButton(
              onPressed: () {
                final args = PrakScreenArguments(
                  'Judul Game', 
                  'Genre: Action',
                  'Ini adalah deskripsi singkat dari game.'
                );
                Navigator.pushNamed(context, '/prak_tujuan', arguments: args);
              },
              child: const Text('Ke Halaman Tujuan'),
            ),
          ],
        ),
      ),
    );
  }
}