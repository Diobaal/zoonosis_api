import 'package:flutter/material.dart';

import '../layouts/main_layout.dart';
import '../theme/app_colors.dart';
import '../widgets/chatbot_card.dart';
import '../widgets/stat_card.dart';
import '../widgets/dashboard_chart.dart';
import '../controllers/mascota_controller.dart';
import '../controllers/adopcion_controller.dart';
import '../controllers/denuncia_controller.dart';
import '../controllers/campana_controller.dart';
import '../controllers/usuario_controller.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() =>
      _DashboardPageState();
}

class _DashboardPageState
    extends State<DashboardPage> {
      final MascotaController mascotaController =
    MascotaController();

final AdopcionController adopcionController =
    AdopcionController();

final DenunciaController denunciaController =
    DenunciaController();

final CampanaController campanaController =
    CampanaController();

    final UsuarioController usuarioController =
    UsuarioController();

late int totalMascotas;
late int totalAdopciones;
late int totalDenuncias;
late int totalCampanas;
late int totalUsuarios;

@override
void initState() {
  super.initState();

  totalMascotas =
      mascotaController
          .obtenerMascotas()
          .length;

  totalAdopciones =
      adopcionController
          .obtenerAdopciones()
          .length;

  totalDenuncias =
      denunciaController
          .obtenerDenuncias()
          .length;

  totalCampanas =
      campanaController
          .obtenerCampanas()
          .length;
  totalUsuarios =
      usuarioController.obtenerUsuarios().length;
}
  




  Widget build(BuildContext context) {
    return MainLayout(
      title: "Dashboard",
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "¡Bienvenido Administrador!",
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(
              "Gestiona adopciones, reportes, denuncias y campañas desde un solo lugar.",
              style: TextStyle(
                color: Colors.grey,
                fontSize: 16,
              ),
            ),

            const SizedBox(height: 30),

            Row(
              children: [
                Expanded(
                  child: StatCard(
                    titulo: "Mascotas Perdidas",
                    cantidad: totalMascotas.toString(),
                    color: Colors.purple,
                    icono: Icons.pets,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: StatCard(
                    titulo: "Adopciones",
                    cantidad: totalAdopciones.toString(),
                    color: Colors.yellow,
                    icono: Icons.favorite,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: StatCard(
                    titulo: "Denuncias",
                    cantidad: totalDenuncias.toString(),
                    color: Colors.red,
                    icono: Icons.shield,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: StatCard(
                    titulo: "Campañas",
                    cantidad: totalCampanas.toString(),
                    color: Colors.green,
                    icono: Icons.campaign,
                  ),
                ),
                 const SizedBox(width: 15),
                  Expanded(
                  child: StatCard(
                  titulo: "Usuarios",
                  cantidad: totalUsuarios.toString(),
                  color: Colors.purple,
                  icono: Icons.people,
                   ),
                ),

              ],
            ),

            const SizedBox(height: 30),

            SizedBox(
              height: 450,
              child: Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Container(
                      padding: const EdgeInsets.all(25),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(25),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 10,
                            offset: const Offset(0, 5),
                          ),
                        ],
                      ),
                      child: const Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Estadísticas Generales",
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          SizedBox(height: 20),

                          Expanded(
                            child: DashboardChart(),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 20),

                  const Expanded(
                    child: ChatbotCard(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: const Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    "Actividad Reciente",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  ListTile(
                    leading: Icon(Icons.pets),
                    title: Text(
                      "Nueva mascota reportada como perdida",
                    ),
                    subtitle: Text(
                      "Hace 10 minutos",
                    ),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.favorite),
                    title: Text(
                      "Nueva solicitud de adopción",
                    ),
                    subtitle: Text(
                      "Hace 1 hora",
                    ),
                  ),

                  Divider(),

                  ListTile(
                    leading: Icon(Icons.shield),
                    title: Text(
                      "Nueva denuncia registrada",
                    ),
                    subtitle: Text(
                      "Hace 2 horas",
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
