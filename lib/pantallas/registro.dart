import 'package:flutter/material.dart';

class RegistroPage extends StatefulWidget {
  const RegistroPage({super.key});

  @override
  State<RegistroPage> createState() => _RegistroPageState();
}

class _RegistroPageState extends State<RegistroPage> {
  // Controladores para capturar el texto
  final _nombreController = TextEditingController();
  final _correoController = TextEditingController();
  final _passController = TextEditingController();
  final _fechaController = TextEditingController();

  void _registrarUsuario() {
    // Validación simple: si el nombre no está vacío, simulamos éxito
    if (_nombreController.text.isNotEmpty && _correoController.text.contains('@')) {
      
      // Mostramos un mensaje de éxito con el nombre del usuario
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("¡Cuenta creada para ${_nombreController.text}! Bienvenido."),
          backgroundColor: Colors.green,
        ),
      );

      // Navegamos al inicio (puedes usar las credenciales de prueba previas también)
      Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Por favor, llena todos los campos correctamente.")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    const Color azulPrimario = Color(0xFF0D47A1);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Registrar Cuenta", style: TextStyle(color: Colors.white)),
        backgroundColor: azulPrimario,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(25.0),
        child: Column(
          children: [
            const Icon(Icons.person_add_alt_1, size: 80, color: azulPrimario),
            const SizedBox(height: 30),
            
            // Campo Nombre
            _buildTextField(_nombreController, "Nombre completo", Icons.person),
            const SizedBox(height: 15),
            
            // Campo Correo
            _buildTextField(_correoController, "Correo electrónico", Icons.email),
            const SizedBox(height: 15),
            
            // Campo Contraseña
            _buildTextField(_passController, "Contraseña", Icons.lock, obscure: true),
            const SizedBox(height: 15),
            
            // Campo Fecha de Nacimiento
            _buildTextField(_fechaController, "Fecha de nacimiento (DD/MM/AAAA)", Icons.calendar_today),
            
            const SizedBox(height: 40),
            
            Row(
              children: [
                // Botón Regresar en ROJO
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Regresar"),
                  ),
                ),
                const SizedBox(width: 15),
                
                // Botón Enviar en AZUL
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: azulPrimario,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    onPressed: _registrarUsuario,
                    child: const Text("Enviar"),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            const Text(
              "Nota: Use admin@yeyo.com / 123456 para acceso rápido.",
              style: TextStyle(fontSize: 10, color: Colors.grey),
            )
          ],
        ),
      ),
    );
  }

  // Widget auxiliar para crear los campos de texto rápidamente
  Widget _buildTextField(TextEditingController controller, String label, IconData icon, {bool obscure = false}) {
    return TextField(
      controller: controller,
      obscureText: obscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFF0D47A1)),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: Color(0xFF0D47A1), width: 2),
        ),
      ),
    );
  }
}