import 'package:flutter/material.dart';
import '../layouts/main_layout.dart';

class UsuariosPage extends StatefulWidget {
  const UsuariosPage({super.key});

  @override
  State<UsuariosPage> createState() => _UsuariosPageState();
}

class _UsuariosPageState extends State<UsuariosPage> {
  final TextEditingController buscarController = TextEditingController();
  final TextEditingController nombreController = TextEditingController();
  final TextEditingController correoController = TextEditingController();
  final TextEditingController rolController = TextEditingController();
  final TextEditingController estadoController = TextEditingController();

  final List<Map<String, dynamic>> usuarios = [
    {
      "nombre": "Administrador",
      "correo": "admin@zoonosis.com",
      "rol": "Administrador",
      "estado": "Activo",
    },
    {
      "nombre": "Operador 1",
      "correo": "operador@zoonosis.com",
      "rol": "Operador",
      "estado": "Activo",
    },
  ];

  List<Map<String, dynamic>> usuariosFiltrados = [];

  @override
  void initState() {
    super.initState();
    usuariosFiltrados = List.from(usuarios);
  }

  void filtrarUsuarios(String texto) {
    setState(() {
      final query = texto.toLowerCase();
      usuariosFiltrados = usuarios.where((usuario) {
        return usuario["nombre"]
                .toString()
                .toLowerCase()
                .contains(query) ||
            usuario["correo"]
                .toString()
                .toLowerCase()
                .contains(query) ||
            usuario["rol"]
                .toString()
                .toLowerCase()
                .contains(query) ||
            usuario["estado"]
                .toString()
                .toLowerCase()
                .contains(query);
      }).toList();
    });
  }

  void mostrarFormulario() {
    nombreController.clear();
    correoController.clear();
    rolController.clear();
    estadoController.clear();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Nuevo Usuario'),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nombreController,
                  decoration: const InputDecoration(labelText: 'Nombre'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: correoController,
                  decoration: const InputDecoration(labelText: 'Correo'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: rolController,
                  decoration: const InputDecoration(labelText: 'Rol'),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: estadoController,
                  decoration: const InputDecoration(labelText: 'Estado'),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancelar'),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  usuarios.add({
                    'nombre': nombreController.text,
                    'correo': correoController.text,
                    'rol': rolController.text,
                    'estado': estadoController.text,
                  });
                  usuariosFiltrados = List.from(usuarios);
                });
                Navigator.pop(context);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: 'Usuarios',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Gestión de Usuarios',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: estadisticaCard(
                  'Administradores',
                  usuarios
                      .where((u) => u['rol'] == 'Administrador')
                      .length
                      .toString(),
                  Icons.admin_panel_settings,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: estadisticaCard(
                  'Operadores',
                  usuarios
                      .where((u) => u['rol'] == 'Operador')
                      .length
                      .toString(),
                  Icons.badge,
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: estadisticaCard(
                  'Ciudadanos',
                  usuarios.length.toString(),
                  Icons.people,
                  Colors.green,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: buscarController,
                  onChanged: filtrarUsuarios,
                  decoration: InputDecoration(
                    hintText: 'Buscar usuario...',
                    prefixIcon: const Icon(Icons.search),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              ElevatedButton.icon(
                onPressed: mostrarFormulario,
                icon: const Icon(Icons.add),
                label: const Text('Nuevo Usuario'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Card(
              child: SingleChildScrollView(
                child: DataTable(
                  columns: const [
                    DataColumn(label: Text('Nombre')),
                    DataColumn(label: Text('Correo')),
                    DataColumn(label: Text('Rol')),
                    DataColumn(label: Text('Estado')),
                  ],
                  rows: usuariosFiltrados.map((usuario) {
                    return DataRow(
                      cells: [
                        DataCell(Text(usuario['nombre'].toString())),
                        DataCell(Text(usuario['correo'].toString())),
                        DataCell(Text(usuario['rol'].toString())),
                        DataCell(
                          Chip(
                            label: Text(usuario['estado'].toString()),
                          ),
                        ),
                      ],
                    );
                  }).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget estadisticaCard(
    String titulo,
    String cantidad,
    IconData icono,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color,
            child: Icon(
              icono,
              color: Colors.white,
            ),
          ),
          const SizedBox(width: 15),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(titulo),
              Text(
                cantidad,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
