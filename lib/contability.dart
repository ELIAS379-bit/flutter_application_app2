import 'package:flutter/material.dart';

class Contability extends StatelessWidget {
  const Contability({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.calculate_sharp, size: 80, color: Colors.purple),
          SizedBox(height: 20),
          Text(
            'Bienvenidos a la contabilidad',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.purple),
          ),
        ],
      ),
    );
  }
}