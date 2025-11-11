import 'package:flutter/material.dart';
import 'package:mobile_resources_app/pages/qr_generate_page.dart';
import 'pages/camera_page.dart';
import 'pages/gps_page.dart';
import 'pages/qr_scan_page.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Recursos Móviles',
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFFF8F3),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFB2EBF2),
          titleTextStyle: TextStyle(
            color: Color(0xFF37474F),
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
          iconTheme: IconThemeData(color: Color(0xFF37474F)),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFD1C4E9),
            foregroundColor: const Color(0xFF37474F),
            textStyle: const TextStyle(fontWeight: FontWeight.w600),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.all(Radius.circular(12)),
            ),
            padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
          ),
        ),
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Recursos Móviles")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _menuButton(context, "📸 Usar Cámara", const CameraPage()),
              _menuButton(context, "📍 Obtener GPS", const GpsPage()),
              _menuButton(context, "🔍 Leer Código QR", const QrScanPage()),
              _menuButton(context, "🧾 Generar Código QR", const QrGeneratePage()),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuButton(BuildContext context, String text, Widget page) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.symmetric(vertical: 10),
      child: ElevatedButton(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        ),
        child: Text(text, style: const TextStyle(fontSize: 18)),
      ),
    );
  }
}
