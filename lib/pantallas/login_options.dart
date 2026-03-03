import 'package:flutter/material.dart';

class LoginOptionsPage extends StatelessWidget {
  const LoginOptionsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Forma de iniciar sesión", style: TextStyle(color: Colors.white)),
        backgroundColor: const Color(0xFF0D47A1),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),
          Center(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.network(
                'https://images.unsplash.com/photo-1512917774080-9991f1c4c750?q=80&w=400',
                height: 200, width: 350, fit: BoxFit.cover,
              ),
            ),
          ),
          const Spacer(),
          
          // --- BOTONES SEPARADOS ---
          _botonIngresarSinCuenta(context),
          _botonRegistrarCuenta(context),
          
          const SizedBox(height: 50),
        ],
      ),
    );
  }

  // Primer Botón: Navega a '/inicio'
  Widget _botonIngresarSinCuenta(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 40),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.yellow, // Puedes cambiar el color aquí
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
          onPressed: () => Navigator.pushNamed(context, '/inicio'), // Ruta cambiada a /inicio
          child: const Text("Ingresar sin cuenta", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }

  // Segundo Botón: Navega a '/registro'
  Widget _botonRegistrarCuenta(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 40),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.amber, // Un tono diferente para distinguir
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            padding: const EdgeInsets.symmetric(vertical: 15),
          ),
          onPressed: () => Navigator.pushNamed(context, '/registro'),
          child: const Text("Registrar cuenta", style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}