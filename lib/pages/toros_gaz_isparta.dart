// ignore_for_file: use_super_parameters, library_private_types_in_public_api

import 'package:flutter/material.dart';
import "toros_gaz_ana_sayfa.dart"; // Ana Sayfa sayfasını import ediyoruz
import 'toros_gaz_hakkimizda.dart'; // Hakkımızda sayfasını import ediyoruz
import 'toros_gaz_iletisim.dart'; // İletişim sayfasını import ediyoruz
import 'toros_gaz_ayarlar.dart'; // Ayarlar sayfasını import ediyoruz
import 'toros_gaz_bilgi.dart'; // Bilgi sayfasını import ediyoruz

class TorosGazIsparta extends StatefulWidget {
  const TorosGazIsparta({Key? key}) : super(key: key);

  @override
  _TorosGazIspartaState createState() => _TorosGazIspartaState();
}

class _TorosGazIspartaState extends State<TorosGazIsparta> {
  int _selectedIndex = 0;

  // Sayfaların içeriği burada tanımlanabilir
  final List<Widget> _pages = [
    const TorosGazAnaSayfa(),
    const TorosGazHakkimizda(),
    const TorosGazIletisim(),
    const TorosGazAyarlar(),
    const TorosGazBilgi(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toros Gaz Isparta')),
      body: _pages[_selectedIndex], // Burada sayfa içeriği seçiliyor
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: Colors.blueAccent, // Arka plan rengi
        selectedItemColor: const Color.fromARGB(
          255,
          192,
          53,
          53,
        ), // Seçilen butonun rengi
        unselectedItemColor: Colors.black45, // Seçilmeyen butonun rengi
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Sayfa'),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Hakkımızda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_mail),
            label: 'İletişim',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Ayarlar'),
          BottomNavigationBarItem(icon: Icon(Icons.info), label: 'Bilgi'),
        ],
      ),
    );
  }
}
