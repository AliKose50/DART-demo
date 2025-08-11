// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:trgaz/pages/toros_gaz_isparta.dart';
import 'package:trgaz/pages/toros_gaz_kutahya.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Toros Gaz Yönetim',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const AnaSayfa(),
    );
  }
}

class AnaSayfa extends StatelessWidget {
  const AnaSayfa({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Şirket Seçimi')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TorosGazIsparta(),
                  ),
                );
              },
              child: const Text('Toros Gaz Isparta'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const TorosGazKutahya(),
                  ),
                );
              },
              child: const Text('Toros Gaz Kütahya'),
            ),
          ],
        ),
      ),
    );
  }
}
