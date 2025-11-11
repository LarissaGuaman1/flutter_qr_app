import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class GpsPage extends StatefulWidget {
  const GpsPage({super.key});

  @override
  State<GpsPage> createState() => _GpsPageState();
}

class _GpsPageState extends State<GpsPage> {
  String location = "Presiona el botón para obtener tu ubicación.";

  Future<void> _getLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        location = "Los servicios de ubicación están desactivados.";
      });
      return;
    }

    permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      setState(() {
        location = "Permiso de ubicación denegado.";
      });
      return;
    }

    final Position pos = await Geolocator.getCurrentPosition();
    setState(() {
      location = "📍 Latitud: ${pos.latitude}\n📍 Longitud: ${pos.longitude}";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("GPS")),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                location,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 16, color: Color(0xFF37474F)),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _getLocation,
                child: const Text("Obtener Ubicación"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
