import 'package:flutter/material.dart';
import '../layouts/main_layout.dart';

class DenunciasPage extends StatefulWidget {
  const DenunciasPage({super.key});

  @override
  State<DenunciasPage> createState() => _DenunciasPageState();
}

class _DenunciasPageState extends State<DenunciasPage> {
  final TextEditingController buscarController = TextEditingController();

  final TextEditingController categoriaController = TextEditingController();

  final TextEditingController descripcionController = TextEditingController();

  final TextEditingController prioridadController = TextEditingController();

  final TextEditingController estadoController = TextEditingController();

  final TextEditingController fechaController =
    TextEditingController();

final List<Map<String, dynamic>> denuncias = [
  {
    "categoria": "Maltrato Animal",
    "descripcion":
        "Perro golpeado en vía pública",
    "prioridad": "Alta",
    "estado": "Pendiente",
    "fecha": "12/06/2026",
  },
  {
    "categoria": "Abandono",
    "descripcion":
        "Gato abandonado en parque",
    "prioridad": "Media",
    "estado": "Resuelta",
    "fecha": "10/06/2026",
  },
];

  List<Map<String, dynamic>> denunciasFiltradas = [];

  @override
  void initState() {
    super.initState();
    denunciasFiltradas = List.from(denuncias);
  }

  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: "Denuncias",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Gestión de Denuncias",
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
                  "Total",
                  denuncias.length.toString(),
                  Icons.warning,
                  Colors.blue,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: estadisticaCard(
                  "Pendientes",
                  denuncias
                      .where(
                        (d) => d["estado"] == "Pendiente",
                      )
                      .length
                      .toString(),
                  Icons.schedule,
                  Colors.orange,
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: estadisticaCard(
                  "Resueltas",
                  denuncias
                      .where(
                        (d) => d["estado"] == "Resuelta",
                      )
                      .length
                      .toString(),
                  Icons.check_circle,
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
        onChanged: filtrarDenuncias,
        decoration: InputDecoration(
          hintText: "Buscar denuncia...",
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(
            borderRadius:
                BorderRadius.circular(12),
          ),
        ),
      ),
    ),

    const SizedBox(width: 15),

    ElevatedButton.icon(
      onPressed: mostrarFormulario,
      icon: const Icon(Icons.add),
      label: const Text(
        "Nueva Denuncia",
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
    label: Text("Categoría"),
  ),

  DataColumn(
    label: Text("Descripción"),
  ),

  DataColumn(
    label: Text("Prioridad"),
  ),

  DataColumn(
    label: Text("Estado"),
  ),

  DataColumn(
    label: Text("Fecha"),
  ),

  DataColumn(
    label: Text("Acciones"),
  ),
                  ],

                  rows: denunciasFiltradas.map((denuncia) {

  return DataRow(
    cells: [

      DataCell(
  Text(denuncia["categoria"]),
),

DataCell(
  Text(denuncia["descripcion"]),
),

DataCell(
  Text(denuncia["prioridad"]),
),

DataCell(
  Chip(
    label: Text(
      denuncia["estado"],
    ),
    backgroundColor:
        denuncia["estado"] == "Pendiente"
            ? Colors.orange.shade100
            : Colors.green.shade100,
  ),
),

DataCell(
  Text(denuncia["fecha"]),
),

      DataCell(
        Row(
          children: [

            IconButton(
              onPressed: () {
                editarDenuncia(denuncia);
              },
              icon: const Icon(
                Icons.edit,
                color: Colors.blue,
              ),
            ),

            IconButton(
              onPressed: () {
                eliminarDenuncia(denuncia);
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
  void filtrarDenuncias(String texto) {

  setState(() {

    denunciasFiltradas =
        denuncias.where((denuncia) {

      return denuncia["categoria"]
          .toString()
          .toLowerCase()
          .contains(
            texto.toLowerCase(),
          );

    }).toList();
  });
}
void mostrarFormulario() {

  categoriaController.clear();
  descripcionController.clear();
  prioridadController.clear();
  estadoController.clear();
  fechaController.clear();

  showDialog(
    context: context,
    builder: (context) {

      return AlertDialog(
        title: const Text(
          "Registrar Denuncia",
        ),

        content: SizedBox(
          width: 450,

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,

              children: [

                TextField(
                  controller:
                      categoriaController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Categoría",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller:
                      descripcionController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Descripción",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller:
                      prioridadController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Prioridad",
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

                const SizedBox(height: 10),

                TextField(
                  controller:
                      fechaController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Fecha",
                  ),
                ),
              ],
            ),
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

                denuncias.add({

                  "categoria":
                      categoriaController.text,

                  "descripcion":
                      descripcionController.text,

                  "prioridad":
                      prioridadController.text,

                  "estado":
                      estadoController.text,

                  "fecha":
                      fechaController.text,
                });

                denunciasFiltradas =
                    List.from(
                        denuncias);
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

void editarDenuncia(
  Map<String, dynamic> denuncia,
) {

  categoriaController.text =
      denuncia["categoria"];

  descripcionController.text =
      denuncia["descripcion"];

  prioridadController.text =
      denuncia["prioridad"];

  estadoController.text =
      denuncia["estado"];

  fechaController.text =
      denuncia["fecha"];

  showDialog(
    context: context,
    builder: (context) {

      return AlertDialog(
        title: const Text(
          "Editar Denuncia",
        ),

        content: SizedBox(
          width: 450,

          child: SingleChildScrollView(
            child: Column(
              mainAxisSize:
                  MainAxisSize.min,

              children: [

                TextField(
                  controller:
                      categoriaController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Categoría",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller:
                      descripcionController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Descripción",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller:
                      prioridadController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Prioridad",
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

                const SizedBox(height: 10),

                TextField(
                  controller:
                      fechaController,
                  decoration:
                      const InputDecoration(
                    labelText:
                        "Fecha",
                  ),
                ),
              ],
            ),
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

                denuncia["categoria"] =
                    categoriaController.text;

                denuncia["descripcion"] =
                    descripcionController.text;

                denuncia["prioridad"] =
                    prioridadController.text;

                denuncia["estado"] =
                    estadoController.text;

                denuncia["fecha"] =
                    fechaController.text;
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

void eliminarDenuncia(
  Map<String, dynamic> denuncia,
) {

  showDialog(
    context: context,
    builder: (context) {

      return AlertDialog(
        title: const Text(
          "Eliminar Denuncia",
        ),

        content: Text(
          "¿Desea eliminar la denuncia '${denuncia["categoria"]}'?",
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

                denuncias.remove(denuncia);

                denunciasFiltradas =
                    List.from(denuncias);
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

