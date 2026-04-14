

import 'package:flutter/material.dart';

class LookForScrren extends StatelessWidget{
  const LookForScrren({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Buscar Pelicula"),
      ),
      body: Center(
        child: Text("Buscando Pelicula"),
      ),
    );
  }
}