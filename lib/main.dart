import 'package:flutter/material.dart';
import 'home.dart';
import 'school.dart';
import 'business.dart';
import 'contability.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int _paginaActual = 0;

  final List<Widget> _paginas = [
    const Home(),
    const School(),
    const Business(),
    const Contability()
  ];

  // Lista de colores para la AppBar y la barra de navegación
  final List<Color> _colores = [
    Colors.blue,
    Colors.green,
    Colors.orange,
    Colors.purple
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Menú Inferior con Color Dinámico',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Menú inferior'),
          // El color de la AppBar cambia con la página actual.
          backgroundColor: _colores[_paginaActual], 
          foregroundColor: Colors.white,
        ),
        
        body: _paginas[_paginaActual],
        
        bottomNavigationBar: BottomNavigationBar(
          onTap: (int index) {
            setState(() {
              _paginaActual = index;
            });
          },
          currentIndex: _paginaActual,
          
          // Usamos 'shifting' para que el color de fondo de la barra cambie con la página.
          type: BottomNavigationBarType.shifting, 
          
          // Definimos el color del ícono seleccionado (blanco para buen contraste)
          selectedItemColor: Colors.white, 
          // Color de los ítems no seleccionados (semitransparente)
          unselectedItemColor: Colors.white60, 
          
          items: [
            BottomNavigationBarItem(
              icon: const Icon(Icons.home),
              label: 'Inicio',
              // Usamos el color de la lista para el fondo de este ítem
              backgroundColor: _colores[0], 
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.school),
              label: 'Escuela',
              backgroundColor: _colores[1], 
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.business),
              label: 'Negocios',
              backgroundColor: _colores[2], 
            ),
            BottomNavigationBarItem(
              icon: const Icon(Icons.calculate_sharp),
              label: 'Contabilidad',
              backgroundColor: _colores[3], 
            ),
          ],
        ),
      ),
    );
  }
}