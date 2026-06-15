import 'package:flutter/material.dart';

class StatsCard extends StatelessWidget {
  final String titulo;
  final String cantidad;
  final IconData icono;
  final Color color;

  const StatsCard({
    super.key,
    required this.titulo,
    required this.cantidad,
    required this.icono,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      child: Padding(
        padding: const EdgeInsets.all(20),

        child: Row(
          children: [

            CircleAvatar(
              radius: 25,
              backgroundColor: color,
              child: Icon(
                icono,
                color: Colors.white,
              ),
            ),

            const SizedBox(width: 15),

            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [

                Text(titulo),

                Text(
                  cantidad,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight:
                        FontWeight.bold,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}