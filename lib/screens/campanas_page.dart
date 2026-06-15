import 'package:flutter/material.dart';
import '../layouts/main_layout.dart';

class CampanasPage extends StatefulWidget {
  const CampanasPage({super.key});

  @override
  State<CampanasPage> createState() => _CampanasPageState();
}

class _CampanasPageState extends State<CampanasPage> {
  final TextEditingController buscarController = TextEditingController();
  final TextEditingController tituloController = TextEditingController();
  final TextEditingController lugarController = TextEditingController();
  final TextEditingController fechaController = TextEditingController();
  final TextEditingController estadoController = TextEditingController();

  final List<Map<String, dynamic>> campanas = [
    {
      "titulo": "Vacunación Antirrábica",
      "lugar": "Punata",
      "fecha": "15/07/2026",
      "estado": "Activa",
    },
    {
      "titulo": "Esterilización Gratuita",
      "lugar": "Cliza",
      "fecha": "25/07/2026",
      "estado": "Programada",
    },
  ];

  List<Map<String, dynamic>> campanasFiltradas = [];

  @override
  void initState() {
    super.initState();
    campanasFiltradas = List.from(campanas);
  }

  void filtrarCampanas(String texto) {
    setState(() {
      campanasFiltradas = campanas.where((campana) {
        return campana["titulo"]
                .toString()
                .toLowerCase()
                .contains(texto.toLowerCase()) ||
            campana["lugar"]
                .toString()
                .toLowerCase()
                .contains(texto.toLowerCase()) ||
            campana["estado"]
                .toString()
                .toLowerCase()
                .contains(texto.toLowerCase());
      }).toList();
    });
  }

  void mostrarFormulario() {
    tituloController.clear();
    lugarController.clear();
    fechaController.clear();
    estadoController.clear();

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Nueva Campaña"),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloController,
                  decoration: const InputDecoration(labelText: "Título"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: lugarController,
                  decoration: const InputDecoration(labelText: "Lugar"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: fechaController,
                  decoration: const InputDecoration(labelText: "Fecha"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: estadoController,
                  decoration: const InputDecoration(labelText: "Estado"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  campanas.add({
                    "titulo": tituloController.text,
                    "lugar": lugarController.text,
                    "fecha": fechaController.text,
                    "estado": estadoController.text,
                  });
                  campanasFiltradas = List.from(campanas);
                });
                Navigator.pop(context);
              },
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }

  void editarCampana(Map<String, dynamic> campana) {
    tituloController.text = campana["titulo"] ?? "";
    lugarController.text = campana["lugar"] ?? "";
    fechaController.text = campana["fecha"] ?? "";
    estadoController.text = campana["estado"] ?? "";

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Editar Campaña"),
          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: tituloController,
                  decoration: const InputDecoration(labelText: "Título"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: lugarController,
                  decoration: const InputDecoration(labelText: "Lugar"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: fechaController,
                  decoration: const InputDecoration(labelText: "Fecha"),
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: estadoController,
                  decoration: const InputDecoration(labelText: "Estado"),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  campana["titulo"] = tituloController.text;
                  campana["lugar"] = lugarController.text;
                  campana["fecha"] = fechaController.text;
                  campana["estado"] = estadoController.text;
                  campanasFiltradas = List.from(campanas);
                });
                Navigator.pop(context);
              },
              child: const Text("Actualizar"),
            ),
          ],
        );
      },
    );
  }

  void eliminarCampana(Map<String, dynamic> campana) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Eliminar Campaña"),
          content: const Text("¿Desea eliminar esta campaña?"),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancelar"),
            ),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  campanas.remove(campana);
                  campanasFiltradas = List.from(campanas);
                });
                Navigator.pop(context);
              },
              child: const Text("Eliminar"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: "Campañas",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Campañas de Bienestar Animal",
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
                  "Programadas",
                  campanas
                      .where((c) => c["estado"] == "Programada")
                      .length
                      .toString(),
                  Icons.event,
                  Colors.orange,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: estadisticaCard(
                  "Activas",
                  campanas
                      .where((c) => c["estado"] == "Activa")
                      .length
                      .toString(),
                  Icons.campaign,
                  Colors.green,
                ),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: estadisticaCard(
                  "Finalizadas",
                  campanas
                      .where((c) => c["estado"] == "Finalizada")
                      .length
                      .toString(),
                  Icons.check_circle,
                  Colors.blue,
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
                  onChanged: filtrarCampanas,
                  decoration: InputDecoration(
                    hintText: "Buscar campaña...",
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
                label: const Text("Nueva Campaña"),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: Card(
              child: SingleChildScrollView(
                child: DataTable(
                  columns: const [
                    DataColumn(
                      label: Text("Título"),
                    ),
                    DataColumn(
                      label: Text("Lugar"),
                    ),
                    DataColumn(
                      label: Text("Fecha"),
                    ),
                    DataColumn(
                      label: Text("Estado"),
                    ),
                    DataColumn(
                      label: Text("Acciones"),
                    ),
                  ],
                  rows: campanasFiltradas.map((campana) {
                    final estado = campana["estado"].toString();
                    final color = estado == "Activa"
                        ? Colors.green.shade100
                        : estado == "Finalizada"
                            ? Colors.blue.shade100
                            : Colors.orange.shade100;
                    return DataRow(
                      cells: [
                        DataCell(Text(campana["titulo"].toString())),
                        DataCell(Text(campana["lugar"].toString())),
                        DataCell(Text(campana["fecha"].toString())),
                        DataCell(
                          Chip(
                            label: Text(estado),
                            backgroundColor: color,
                          ),
                        ),
                        DataCell(
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                                onPressed: () => editarCampana(campana),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () => eliminarCampana(campana),
                              ),
                            ],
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
