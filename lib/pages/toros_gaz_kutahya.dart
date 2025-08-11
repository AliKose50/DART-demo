// ignore_for_file: use_super_parameters, library_private_types_in_public_api

import 'package:flutter/material.dart';

class TorosGazKutahya extends StatefulWidget {
  const TorosGazKutahya({Key? key}) : super(key: key);

  @override
  _TorosGazKutahyaState createState() => _TorosGazKutahyaState();
}

class _TorosGazKutahyaState extends State<TorosGazKutahya> {
  int _selectedIndex = 0;

  // Sayfaların içeriği burada tanımlanabilir
  final List<Widget> _pages = [
    const Center(child: Text('Ana Sayfa')),
    const Center(child: Text('Hakkımızda')),
    const Center(child: Text('İletişim')),
    const Center(child: Text('Ayarlar')),
    const Center(child: Text('Bilgi')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Toros Gaz Kütahya')),
      body: _pages[_selectedIndex], // Burada sayfa içeriği seçiliyor
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        backgroundColor: const Color.fromARGB(
          255,
          245,
          17,
          55,
        ), // Arka plan rengi
        selectedItemColor: const Color.fromARGB(
          255,
          224,
          31,
          31,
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
