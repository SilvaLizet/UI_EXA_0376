import 'package:flutter/material.dart';

// --- CONFIGURACIÓN VISUAL ---
const Color colorFondo = Colors.white;
const Color colorTexto = Colors.black;

// --- 1. PANTALLA DE BIENVENIDA ---
class IntroPage extends StatelessWidget {
  const IntroPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text("Aura - Floreria", style: TextStyle(fontSize: 28, color: colorTexto, fontWeight: FontWeight.w300)),
            const Text("¿Buscas el ramo ideal?", style: TextStyle(fontSize: 26, color: colorTexto, fontWeight: FontWeight.w300)),
            const Text("Lizet Silva. Gpo. 6º - J", style: TextStyle(fontSize: 24, color: colorTexto, fontWeight: FontWeight.w300)),
            const SizedBox(height: 40),
            Image.network(
              'https://raw.githubusercontent.com/SilvaLizet/imagenes_floreria_6J_2026/refs/heads/main/eencia.jpg',
              height: 200,
              fit: BoxFit.contain,
            ),
            const SizedBox(height: 50),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: colorTexto,
                padding: const EdgeInsets.symmetric(horizontal: 50, vertical: 15),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
              ),
              onPressed: () => Navigator.pushNamed(context, '/home'),
              child: const Text("ver catálogo", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
