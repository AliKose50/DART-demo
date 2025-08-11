// ignore_for_file: use_super_parameters

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class TorosGazBilgi extends StatelessWidget {
  const TorosGazBilgi({Key? key}) : super(key: key);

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

            // Mailto URL açma butonu

            // Telefon arama butonu

            // SMS gönderme butonu
            ElevatedButton(
              onPressed: () {
                _launchURL('sms:+905539431750');
              },
              child: const Text('SMS Gönder'),
            ),
          ],
        ),
      ),
    );
  }
}
