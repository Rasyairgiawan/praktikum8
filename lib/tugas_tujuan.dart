import 'package:flutter/material.dart';
import 'tugas_screen_arguments.dart';

class TugasTujuan extends StatelessWidget {
  const TugasTujuan({super.key});

  @override
  Widget build(BuildContext context) {
    // Casting ke model Tugas
    final args = ModalRoute.of(context)!.settings.arguments as TugasScreenArguments;

    return Scaffold(
      backgroundColor: const Color(0xFFF94A29),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Container(
            width: double.maxFinite,
            margin: const EdgeInsets.symmetric(horizontal: 15),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 20), // Spasi atas
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF4F8FB),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: Image.network(args.cover, fit: BoxFit.cover),
                      ),
                      const SizedBox(height: 15),
                      Text(
                        args.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Color.fromARGB(255, 0, 47, 72),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        args.description,
                        style: const TextStyle(
                          fontSize: 14,
                          color: Color.fromARGB(255, 0, 47, 72),
                        ),
                      )
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF0081c9),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
                        child: const Row(
                          children: [
                            Icon(Icons.arrow_back_ios_outlined, size: 15, color: Color(0xFFF4F8FB)),
                            SizedBox(width: 5),
                            Text(' Kembali ke game', style: TextStyle(fontSize: 15, color: Color(0xFFF4F8FB))),
                          ],
                        ),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 20), // Spasi bawah
              ],
            ),
          ),
        ),
      ),
    );
  }
}