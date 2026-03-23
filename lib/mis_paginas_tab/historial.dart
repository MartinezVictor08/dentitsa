import 'package:flutter/material.dart';

class PantallaHistorial extends StatelessWidget {
  const PantallaHistorial({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16.0),
      children: [
        const Text('Historial', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
        const SizedBox(height: 10),
        // Imagen de GitHub
        Image.network('https://raw.githubusercontent.com/MartinezVictor08/imageness/refs/heads/main/2.jfif', height: 150),
        const Text('Mis citas:', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        _tarjetaCita("Limpieza dental", "17 de abril 2026", "Victor"),
        _tarjetaCita("Endodoncia", "18 de julio 2026", "Susana"),
        const SizedBox(height: 20),
        const Text('Pasadas —', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.teal)),
        const SizedBox(height: 10),
        _tarjetaCita("Limpieza dental", "2 de enero", "Victor"),
      ],
    );
  }

  Widget _tarjetaCita(String titulo, String fecha, String doctor) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.teal.shade200, width: 2),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(titulo, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('Fecha: $fecha', style: const TextStyle(fontSize: 14)),
          Text('Doctor: $doctor', style: const TextStyle(fontSize: 14)),
        ],
      ),
    );
  }
}