import 'package:flutter/material.dart';

class ActivityCard extends StatelessWidget {
  const ActivityCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,
          children: [

            const Text(
              "Actividad Reciente",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            actividad(
              Icons.pets,
              "Nueva mascota reportada",
            ),

            actividad(
              Icons.favorite,
              "Adopción registrada",
            ),

            actividad(
              Icons.warning,
              "Nueva denuncia recibida",
            ),

            actividad(
              Icons.campaign,
              "Campaña publicada",
            ),
          ],
        ),
      ),
    );
  }

  Widget actividad(
    IconData icon,
    String texto,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 8,
      ),
      child: Row(
        children: [

          Icon(icon),

          const SizedBox(width: 10),

          Text(texto),
        ],
      ),
    );
  }
}