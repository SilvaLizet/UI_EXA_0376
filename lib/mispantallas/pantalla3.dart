import 'package:flutter/material.dart';

// --- CONFIGURACIÓN VISUAL ---
const Color colorFondo = Colors.white;
const Color colorPrimario = Color(0xFFE0B0FF); // Morado Lila

// --- 3. PANTALLA DE DETALLES ---
class DetailsPage extends StatelessWidget {
  const DetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.white),
        title: const Text("Detalles", style: TextStyle(color: Colors.white)),
      ),
      body: Container(
        margin: const EdgeInsets.only(top: 20),
        decoration: const BoxDecoration(
          color: colorFondo,
          borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
        ),
        child: ListView(
          padding: const EdgeInsets.all(25),
          children: [
            const ListTile(
              leading: Icon(Icons.location_on, color: colorPrimario),
              title: Text(
                "Aura Sucursal Central",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text("Abierto hasta las 18:00"),
            ),
            const SizedBox(height: 20),
            _buildInfoCard("información de envío", {
              "Estado": "Disponible",
              "Entrega": "Hoy mismo",
              "Costo": "\$5.00",
            }),
            const SizedBox(height: 20),
            _buildInfoCard("stock de temporada", {
              "Lirios": "En oferta",
              "Rosas": "Pocas unidades",
              "Girasoles": "Agotado",
            }),
            const SizedBox(height: 30),
            TextButton.icon(
              onPressed: () => Navigator.pushNamedAndRemoveUntil(
                context,
                '/',
                (route) => false,
              ),
              icon: const Icon(Icons.home, color: Colors.grey),
              label: const Text(
                "volver a la bienvenida",
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoCard(String title, Map<String, String> items) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colorPrimario.withOpacity(0.2),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11),
          ),
          const Divider(),
          ...items.entries
              .map(
                (e) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(e.key),
                      Text(
                        e.value,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              )
              .toList(),
        ],
      ),
    );
  }
}
