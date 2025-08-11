// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TorosGazIletisim extends StatelessWidget {
  const TorosGazIletisim({Key? key}) : super(key: key);

  // WhatsApp üzerinden mesaj gönderme fonksiyonu
  Future<void> _launchURL(String url) async {
    final Uri uri = Uri.parse(url); // URL'yi Uri'ye dönüştür
    if (await canLaunchUrl(uri)) {
      // URL'nin açılıp açılamadığını kontrol et
      await launchUrl(uri); // URL'yi aç
    } else {
      throw 'Açılamadı: $url'; // Hata durumunda mesaj göster
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // URL açma butonu

            // Telefon arama butonu
            ElevatedButton(
              onPressed: () {
                _launchURL('tel:+905539431750');
              },
              child: const Text('Telefon Arama'),
            ),

            // SMS gönderme butonu
          ],
        ),
      ),
    );
  }
}
