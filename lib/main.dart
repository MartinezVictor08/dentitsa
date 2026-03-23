import 'package:flutter/material.dart';
import 'mis_paginas_tab/inicio.dart';
import 'mis_paginas_tab/contacto.dart';
import 'mis_paginas_tab/cita.dart';
import 'mis_paginas_tab/doctores.dart';
import 'mis_paginas_tab/historial.dart';

void main() => runApp(const DentalSmileApp());

class DentalSmileApp extends StatefulWidget {
  const DentalSmileApp({super.key});

  @override
  State<DentalSmileApp> createState() => _DentalSmileAppState();
}

class _DentalSmileAppState extends State<DentalSmileApp> {
  int _index = 4; // Iniciamos en Historial por defecto

  final List<Widget> _paginas = [
    const PantallaInicio(),
    const PantallaContacto(),
    const PantallaCita(),
    const PantallaDoctores(),
    const PantallaHistorial(),
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
      home: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 170, 255, 230),
          surfaceTintColor: Colors.transparent,
          leading: const Icon(Icons.health_and_safety, color: Colors.teal),
          title: const Text('Smile', style: TextStyle(fontWeight: FontWeight.bold)),
          actions: const [
            Padding(
              padding: EdgeInsets.only(right: 16),
              child: Icon(Icons.person_outline, size: 30),
            ),
          ],
        ),
        body: _paginas[_index],
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _index,
          onTap: (n) => setState(() => _index = n),
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.teal,
          unselectedItemColor: Colors.grey,
          items: const [
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
            BottomNavigationBarItem(icon: Icon(Icons.phone), label: "Contacto"),
            BottomNavigationBarItem(icon: Icon(Icons.calendar_month), label: "Cita"),
            BottomNavigationBarItem(icon: Icon(Icons.people), label: "Doctores"),
            BottomNavigationBarItem(icon: Icon(Icons.history), label: "Historial"),
          ],
        ),
      ),
    );
  }
}