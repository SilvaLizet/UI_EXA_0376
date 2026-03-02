import 'package:flutter/material.dart';

// --- CONFIGURACIÓN VISUAL ---
const Color colorFondo = Colors.white;
const Color colorPrimario = Color(0xFFE0B0FF); // Morado Lila
const Color colorTexto = Colors.black;

// --- 2. PANTALLA PRINCIPAL (CATÁLOGO) ---
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: () {},
        ),
        title: const Text("Aura - Floreria", style: TextStyle(color: Colors.white, fontSize: 16)),
        centerTitle: true,
        actions: const [Icon(Icons.person_outline, color: Colors.white), SizedBox(width: 10)],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: TextField(
              decoration: InputDecoration(
                hintText: "buscar flores...",
                hintStyle: const TextStyle(color: Colors.white70),
                prefixIcon: const Icon(Icons.search, color: Colors.white70),
                filled: true,
                fillColor: Colors.grey[900],
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(30), borderSide: BorderSide.none),
              ),
            ),
          ),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                color: colorFondo,
                borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Ciudad Juarez, Chih.", style: TextStyle(fontWeight: FontWeight.bold)),
                  const Text("10:00 AM"),
                  const SizedBox(height: 20),
                  // EL LOGO PRINCIPAL AHORA LLEVA A DETALLES
                  GestureDetector(
                    onTap: () => Navigator.pushNamed(context, '/details'),
                    child: const Icon(Icons.filter_vintage, size: 80, color: colorPrimario),
                  ),
                  const Text("24°C", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                  const Text("Día perfecto para orquídeas", style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 30),
                  
                  // --- APARTADO DE FLORES RECOMENDADAS EN UN MISMO RECUADRO ---
                  const Text("flores recomendadas", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)),
                  const SizedBox(height: 10),
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    decoration: BoxDecoration(
                      color: Colors.grey[200], // Recuadro gris como la imagen original
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildHoverIcon(Icons.yard, "Rosas", context),
                        _buildHoverIcon(Icons.local_florist, "Lirios", context),
                        _buildHoverIcon(Icons.eco, "Tulipán", context),
                        _buildHoverIcon(Icons.wb_sunny, "Girasol", context),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Widget con efecto de sombreado al tocar/pasar mouse
  Widget _buildHoverIcon(IconData icono, String etiqueta, BuildContext context) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/details'),
      borderRadius: BorderRadius.circular(10),
      hoverColor: colorPrimario.withOpacity(0.4), // Sombreado al pasar mouse
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Icon(icono, color: colorTexto, size: 28),
            const SizedBox(height: 5),
            Text(etiqueta, style: const TextStyle(fontSize: 10, color: colorTexto)),
          ],
        ),
      ),
    );
  }
}
