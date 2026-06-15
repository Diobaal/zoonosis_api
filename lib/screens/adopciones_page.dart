import 'package:flutter/material.dart';
import '../layouts/main_layout.dart';

class AdopcionesPage extends StatefulWidget {
  const AdopcionesPage({super.key});

  @override
  State<AdopcionesPage> createState() => _AdopcionesPageState();
}

class _AdopcionesPageState extends State<AdopcionesPage> {
  final TextEditingController buscarController = TextEditingController();

  final TextEditingController nombreController = TextEditingController();

  final TextEditingController razaController = TextEditingController();

  final TextEditingController edadController = TextEditingController();

  final TextEditingController solicitanteController = TextEditingController();

  final TextEditingController estadoController = TextEditingController();

  final List<Map<String, dynamic>> adopciones = [
    {
      "nombre": "Max",
      "raza": "Labrador",
      "edad": "2 años",
      "solicitante": "Juan Pérez",
      "estado": "Pendiente",
    },
    {
      "nombre": "Luna",
      "raza": "Mestizo",
      "edad": "1 año",
      "solicitante": "María López",
      "estado": "Aprobada",
    },
    {
      "nombre": "Rocky",
      "raza": "Pastor Alemán",
      "edad": "3 años",
      "solicitante": "Carlos Rojas",
      "estado": "Rechazada",
    },
  ];

  List<Map<String, dynamic>> adopcionesFiltradas = [];

  @override
  void initState() {
    super.initState();
    adopcionesFiltradas = List.from(adopciones);
  }
  
  void filtrarAdopciones(String texto) {
  setState(() {
    adopcionesFiltradas = adopciones.where((adopcion) {
      return adopcion["nombre"]
          .toString()
          .toLowerCase()
          .contains(texto.toLowerCase());
    }).toList();
  });
}

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: "Adopciones",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            "Gestión de Adopciones",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: buscarController,
                  onChanged: filtrarAdopciones,
                  decoration: InputDecoration(
                    hintText: "Buscar mascota...",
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
                label: const Text(
                  "Nueva Adopción",
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            children: [

              Expanded(
                child: estadisticaCard(
                  "Total",
                  adopciones.length.toString(),
                  Icons.pets,
                  Colors.blue,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: estadisticaCard(
                  "Pendientes",
                  adopciones
                      .where((a) => a["estado"] == "Pendiente")
                      .length
                      .toString(),
                  Icons.schedule,
                  Colors.orange,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: estadisticaCard(
                  "Aprobadas",
                  adopciones
                      .where((a) => a["estado"] == "Aprobada")
                      .length
                      .toString(),
                  Icons.favorite,
                  Colors.green,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: estadisticaCard(
                  "Rechazadas",
                  adopciones
                      .where((a) => a["estado"] == "Rechazada")
                      .length
                      .toString(),
                  Icons.close,
                  Colors.red,
                ),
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
                      label: Text("Nombre"),
                    ),

                    DataColumn(
                      label: Text("Raza"),
                    ),

                    DataColumn(
                      label: Text("Edad"),
                    ),

                    DataColumn(
                      label: Text("Solicitante"),
                    ),

                    DataColumn(
                      label: Text("Estado"),
                    ),

                    DataColumn(
                      label: Text("Acciones"),
                    ),
                  ],

                  rows: adopcionesFiltradas.map((adopcion) {

                    Color colorEstado = Colors.orange;

                    if (adopcion["estado"] == "Aprobada") {
                      colorEstado = Colors.green;
                    }

                    if (adopcion["estado"] == "Rechazada") {
                      colorEstado = Colors.red;
                    }

                    return DataRow(
                      cells: [

                        DataCell(
                          Text(adopcion["nombre"]),
                        ),

                        DataCell(
                          Text(adopcion["raza"]),
                        ),

                        DataCell(
                          Text(adopcion["edad"]),
                        ),

                        DataCell(
                          Text(adopcion["solicitante"]),
                        ),

                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: colorEstado.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              adopcion["estado"],
                              style: TextStyle(
                                color: colorEstado,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        DataCell(
                          Row(
                            children: [

                              IconButton(
                                onPressed: () {
                                  editarAdopcion(adopcion);
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                              ),

                              IconButton(
                                onPressed: () {
                                  eliminarAdopcion(adopcion);
                                },
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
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
            crossAxisAlignment:
                CrossAxisAlignment.start,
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
          )
        ],
      ),
    );
  }
  void mostrarFormulario() {

  nombreController.clear();
  razaController.clear();
  edadController.clear();
  solicitanteController.clear();
  estadoController.clear();

  showDialog(
    context: context,
    builder: (context) {

      return AlertDialog(
        title: const Text(
          "Registrar Adopción",
        ),

        content: SizedBox(
          width: 400,

          child: Column(
            mainAxisSize:
                MainAxisSize.min,

            children: [

              TextField(
                controller:
                    nombreController,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Nombre Mascota",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    razaController,
                decoration:
                    const InputDecoration(
                  labelText: "Raza",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    edadController,
                decoration:
                    const InputDecoration(
                  labelText: "Edad",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    solicitanteController,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Solicitante",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    estadoController,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Estado",
                ),
              ),
            ],
          ),
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Cancelar",
            ),
          ),

          ElevatedButton(
            onPressed: () {

              setState(() {

                adopciones.add({
                  "nombre":
                      nombreController.text,
                  "raza":
                      razaController.text,
                  "edad":
                      edadController.text,
                  "solicitante":
                      solicitanteController
                          .text,
                  "estado":
                      estadoController.text,
                });

                adopcionesFiltradas =
                    List.from(
                        adopciones);
              });

              Navigator.pop(context);
            },
            child: const Text(
              "Guardar",
            ),
          ),
        ],
      );
    },
  );
}
void editarAdopcion(
  Map<String, dynamic> adopcion,
) {

  nombreController.text =
      adopcion["nombre"];

  razaController.text =
      adopcion["raza"];

  edadController.text =
      adopcion["edad"];

  solicitanteController.text =
      adopcion["solicitante"];

  estadoController.text =
      adopcion["estado"];

  showDialog(
    context: context,
    builder: (context) {

      return AlertDialog(
        title: const Text(
          "Editar Adopción",
        ),

        content: SizedBox(
          width: 400,

          child: Column(
            mainAxisSize:
                MainAxisSize.min,
            children: [

              TextField(
                controller:
                    nombreController,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Mascota",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    razaController,
                decoration:
                    const InputDecoration(
                  labelText: "Raza",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    edadController,
                decoration:
                    const InputDecoration(
                  labelText: "Edad",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    solicitanteController,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Solicitante",
                ),
              ),

              const SizedBox(height: 10),

              TextField(
                controller:
                    estadoController,
                decoration:
                    const InputDecoration(
                  labelText:
                      "Estado",
                ),
              ),
            ],
          ),
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Cancelar",
            ),
          ),

          ElevatedButton(
            onPressed: () {

              setState(() {

                adopcion["nombre"] =
                    nombreController.text;

                adopcion["raza"] =
                    razaController.text;

                adopcion["edad"] =
                    edadController.text;

                adopcion["solicitante"] =
                    solicitanteController
                        .text;

                adopcion["estado"] =
                    estadoController.text;
              });

              Navigator.pop(context);
            },
            child: const Text(
              "Actualizar",
            ),
          ),
        ],
      );
    },
  );
}
void eliminarAdopcion(
    Map<String, dynamic> adopcion) {

  showDialog(
    context: context,
    builder: (context) {

      return AlertDialog(
        title: const Text(
          "Eliminar Adopción",
        ),

        content: const Text(
          "¿Desea eliminar este registro?",
        ),

        actions: [

          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text(
              "Cancelar",
            ),
          ),

          ElevatedButton(
            onPressed: () {

              setState(() {

                adopciones.remove(adopcion);

                adopcionesFiltradas
                    .remove(adopcion);
              });

              Navigator.pop(context);
            },
            child: const Text(
              "Eliminar",
            ),
          ),
        ],
      );
    },
  );
}
}
