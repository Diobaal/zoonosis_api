import 'package:flutter/material.dart';

import '../screens/dashboard_page.dart';
import '../screens/mascotas_perdidas_page.dart';
import '../screens/adopciones_page.dart';
import '../screens/denuncias_page.dart';
import '../screens/campanas_page.dart';
import '../screens/usuarios_page.dart';
import '../theme/app_colors.dart';
import '../screens/login_page.dart';

class Sidebar extends StatelessWidget {
  const Sidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      color: Colors.white,
      child: Column(
        children: [
          const SizedBox(height: 25),

          const CircleAvatar(
            radius: 40,
            backgroundColor: AppColors.primaryBlue,
            child: Icon(
              Icons.pets,
              color: Colors.white,
              size: 40,
            ),
          ),

          const SizedBox(height: 15),

          const Text(
            "ZOONOSIS",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Text(
            "PUNATA",
            style: TextStyle(
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 40),

          menuItem(
            context,
            Icons.dashboard,
            "Dashboard",
            const DashboardPage(),
          ),

          menuItem(
            context,
            Icons.pets,
            "Mascotas Perdidas",
            const MascotasPerdidasPage(),
          ),

          menuItem(
            context,
            Icons.favorite,
            "Adopciones",
            const AdopcionesPage(),
          ),

          menuItem(
            context,
            Icons.shield,
            "Denuncias",
            const DenunciasPage(),
          ),

          menuItem(
            context,
            Icons.campaign,
            "Campañas",
            const CampanasPage(),
          ),

          menuItem(
            context,
            Icons.people,
            "Usuarios",
            const UsuariosPage(),
          ),

          const Spacer(),

          const Divider(),

          ListTile(
  leading: const Icon(Icons.logout),
  title: const Text("Cerrar Sesión"),
  onTap: () {

    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginPage(),
      ),
      (route) => false,
    );

  },
),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Widget menuItem(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 4,
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: AppColors.primaryBlue,
        ),
        title: Text(title),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(
              builder: (_) => page,
            ),
          );
        },
      ),
    );
  }
}