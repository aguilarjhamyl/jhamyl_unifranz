import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  final String usuario;

  const Inicio({Key? key, required this.usuario}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Inicio')),
      body: Center(child: Text('¡Bienvenido!')),
    );
  }
}
