import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class TorosGazAnaSayfa extends StatefulWidget {
  const TorosGazAnaSayfa({Key? key}) : super(key: key);

  @override
  _TorosGazAnaSayfaState createState() => _TorosGazAnaSayfaState();
}

class _TorosGazAnaSayfaState extends State<TorosGazAnaSayfa> {
  late final WebViewController controller;

  @override
  void initState() {
    super.initState();
    // WebView Controller'ı başlatıyoruz
    controller =
        WebViewController()
          ..setJavaScriptMode(
            JavaScriptMode.unrestricted,
          ) // JavaScript desteği açık
          ..loadRequest(
            Uri.parse('https://www.gogoanime.pe/'),
          ); // Web sitesi linkini buraya ekle
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: WebViewWidget(
        controller: controller,
      ), // WebView burada render ediliyor
    );
  }
}
