import 'package:flutter/material.dart';
import 'package:myapp/pantallas/inicio.dart';
import 'package:myapp/pantallas/renta.dart';
import 'package:myapp/pantallas/venta.dart';


void main() {
  runApp(const MiAppYeyo());
}

class MiAppYeyo extends StatelessWidget {
  const MiAppYeyo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yeyo Dwellings',
      initialRoute: '/',
      routes: {
        '/': (context) => const InicioPage(),
        '/renta': (context) => const CasasRentaPage(),
        '/venta': (context) => const CasasVentaPage(),
      },
    );
  }
}