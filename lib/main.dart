import 'package:flutter/material.dart';
import 'package:myapp/pantallas/bienvenida.dart';
import 'package:myapp/pantallas/login_options.dart';
import 'package:myapp/pantallas/registro.dart';
import 'package:myapp/pantallas/inicio.dart';
import 'package:myapp/pantallas/renta.dart';
import 'package:myapp/pantallas/venta.dart';


void main() => runApp(const MiAppYeyo());

class MiAppYeyo extends StatelessWidget {
  const MiAppYeyo({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Yeyo Dwellings',
      // La app ahora inicia en la pantalla de Bienvenida
      initialRoute: '/bienvenida',
      routes: {
        '/bienvenida': (context) => const BienvenidaPage(),
        '/login_options': (context) => const LoginOptionsPage(),
        '/registro': (context) => const RegistroPage(),
        '/': (context) => const InicioPage(),
        '/renta': (context) => const CasasRentaPage(),
        '/venta': (context) => const CasasVentaPage(),
        '/inicio': (context) => const InicioPage(),
      },
    );
  }
}
