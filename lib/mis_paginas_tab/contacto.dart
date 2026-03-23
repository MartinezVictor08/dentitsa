import 'package:flutter/material.dart';

class PantallaContacto extends StatelessWidget {
  const PantallaContacto({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(children: [
      const SizedBox(height: 20),
      const Text('Contacto', style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.teal)),
      Expanded(child: Image.network('https://raw.githubusercontent.com/MartinezVictor08/imageness/refs/heads/main/4.jfif')),
    ]);
  }
}