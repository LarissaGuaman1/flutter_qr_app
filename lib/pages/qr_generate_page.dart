import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:qr_flutter/qr_flutter.dart';

class QrGeneratePage extends StatefulWidget {
  const QrGeneratePage({super.key});

  @override
  State<QrGeneratePage> createState() => _QrGeneratePageState();
}

class _QrGeneratePageState extends State<QrGeneratePage> {
  final TextEditingController _controller = TextEditingController();
  String _data = '';
  Color _qrColor = Colors.indigo; // color inicial del QR
  Color _bgColor = Colors.white;  // color de fondo
  QrEyeStyle _eyeStyle = const QrEyeStyle(eyeShape: QrEyeShape.square, color: Colors.indigo);
  QrDataModuleStyle _dataStyle = const QrDataModuleStyle(dataModuleShape: QrDataModuleShape.square, color: Colors.indigo);

  String _selectedStyle = 'Cuadrado'; // opción inicial

  void _changeQrColor(Color color) {
    setState(() {
      _qrColor = color;
      _eyeStyle = QrEyeStyle(eyeShape: _eyeStyle.eyeShape, color: color);
      _dataStyle = QrDataModuleStyle(dataModuleShape: _dataStyle.dataModuleShape, color: color);
    });
  }

  void _changeBgColor(Color color) {
    setState(() => _bgColor = color);
  }

  void _changeStyle(String style) {
    setState(() {
      _selectedStyle = style;
      _dataStyle = QrDataModuleStyle(
        dataModuleShape: style == 'Puntos'
            ? QrDataModuleShape.circle
            : QrDataModuleShape.square,
        color: _qrColor,
      );
      _eyeStyle = QrEyeStyle(
        eyeShape: style == 'Puntos'
            ? QrEyeShape.circle
            : QrEyeShape.square,
        color: _qrColor,
      );
    });
  }

  void _pickColor(Function(Color) onColorChanged) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Selecciona un color"),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: _qrColor,
              onColorChanged: onColorChanged,
              enableAlpha: false,
              pickerAreaHeightPercent: 0.8,
            ),
          ),
          actions: [
            TextButton(
              child: const Text("Aceptar"),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("🎨 Generar Código QR Personalizado")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: "Texto o enlace para generar QR",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),

            // 🔘 Selector de estilo
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text("Estilo: "),
                DropdownButton<String>(
                  value: _selectedStyle,
                  items: const [
                    DropdownMenuItem(value: 'Cuadrado', child: Text('Cuadrado')),
                    DropdownMenuItem(value: 'Puntos', child: Text('Puntos')),
                  ],
                  onChanged: (value) => _changeStyle(value!),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // 🎨 Botones para cambiar colores
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: () => _pickColor(_changeQrColor),
                  style: ElevatedButton.styleFrom(backgroundColor: _qrColor),
                  child: const Text("Color del QR"),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: () => _pickColor(_changeBgColor),
                  style: ElevatedButton.styleFrom(backgroundColor: _bgColor),
                  child: const Text("Color de Fondo"),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🧾 Botón para generar el QR
            ElevatedButton(
              onPressed: () => setState(() => _data = _controller.text),
              child: const Text("Generar QR"),
            ),

            const SizedBox(height: 20),

            if (_data.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(20),
                color: _bgColor,
                child: QrImageView(
                  data: _data,
                  version: QrVersions.auto,
                  size: 220,
                  eyeStyle: _eyeStyle,
                  dataModuleStyle: _dataStyle,
                  backgroundColor: _bgColor,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
