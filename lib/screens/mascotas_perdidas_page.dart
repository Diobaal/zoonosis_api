import 'package:flutter/material.dart';
import '../layouts/main_layout.dart';
import 'package:flutter/services.dart';
import '../controllers/mascota_controller.dart';
import '../models/mascota.dart';
import '../services/api_service.dart';


class MascotasPerdidasPage extends StatefulWidget {
  const MascotasPerdidasPage({super.key});

  @override
  State<MascotasPerdidasPage> createState() =>
      _MascotasPerdidasPageState();
}

class _MascotasPerdidasPageState
    extends State<MascotasPerdidasPage> {

  final TextEditingController buscarController =
      TextEditingController();

  final TextEditingController nombreController =
      TextEditingController();

  final TextEditingController razaController =
      TextEditingController();

  final TextEditingController zonaController =
      TextEditingController();

  final TextEditingController estadoController =
      TextEditingController();
  
  final TextEditingController sexoController =
    TextEditingController();

  final TextEditingController edadController =
    TextEditingController();

  final TextEditingController colorController =
    TextEditingController();

final MascotaController controller =
    MascotaController();

  final ApiService apiService =
    ApiService();

  
List<Map<String, dynamic>> mascotas = [];

List<Map<String, dynamic>> mascotasFiltradas = [];

@override
void initState() {
  super.initState();
  cargarMascotas();
}

Future<void> cargarMascotas() async {
  try {
    final datos =
        await apiService.obtenerMascotas();

    setState(() {
      mascotas =
          List<Map<String, dynamic>>.from(
              datos);

      mascotasFiltradas =
          List.from(mascotas);
    });
  } catch (e) {
    print(e);
  }
}


  @override
  Widget build(BuildContext context) {
    return MainLayout(
      title: "Mascotas Perdidas",
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Row(
  children: [

    Expanded(
      child: resumenCard(
        "Total",
        mascotas.length.toString(),
        Icons.pets,
        Colors.blue,
      ),
    ),

    const SizedBox(width: 15),

    Expanded(
      child: resumenCard(
        "Perdidas",
        mascotas
            .where(
              (m) => m["estado"] == "Perdido",
            )
            .length
            .toString(),
        Icons.search,
        Colors.red,
      ),
    ),

    const SizedBox(width: 15),

    Expanded(
      child: resumenCard(
        "Encontradas",
        mascotas
            .where(
              (m) => m["estado"] == "Encontrado",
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
                  onChanged: filtrarMascotas,
                  decoration: InputDecoration(
                    hintText: "Buscar mascota...",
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
                label: const Text("Nueva Mascota"),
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
                      label: Text("Foto"),
                    ),
                    

                    DataColumn(
                      label: Text("Nombre"),
                    ),

                    DataColumn(
                      label: Text("Raza"),
                    ),
                    DataColumn(
                      label: Text("Sexo"),
                    ),
                    DataColumn(
                      label: Text("Edad"),
                    ),
                    DataColumn(
                      label: Text("Color"),
                    ),

                    DataColumn(
                      label: Text("Zona"),
                    ),

                    DataColumn(
                      label: Text("Estado"),
                    ),

                    DataColumn(
                      label: Text("Acciones"),
                    ),
                  ],

                  rows: mascotasFiltradas.map((mascota) {

                    return DataRow(
                      cells: [
                        DataCell(
  ClipRRect(
    borderRadius: BorderRadius.circular(10),
    child: Image.network(
      mascota["foto"] ??
          "https://via.placeholder.com/60",
      width: 60,
      height: 60,
      fit: BoxFit.cover,
      errorBuilder:
          (context, error, stackTrace) {
        return const Icon(
          Icons.pets,
          size: 40,
        );
      },
    ),
  ),
),

                        DataCell(
                          Text(mascota["nombre"]),
                        ),

                        DataCell(
                          Text(mascota["raza"]),
                        ),
                        DataCell(
                          Text(mascota["sexo"]),
                        ),
                        DataCell(
                          Text(mascota["edad"]),
                        ),
                        DataCell(
                          Text(mascota["color"]),
                        ),

                        DataCell(
                          Text(mascota["zona"]),
                        ),

                        DataCell(
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: mascota["estado"] == "Perdido"
                                  ? Colors.red.shade100
                                  : Colors.green.shade100,
                              borderRadius:
                                  BorderRadius.circular(10),
                            ),
                            child: Text(
                              mascota["estado"],
                            ),
                          ),
                        ),

                        DataCell(
                          Row(
                            children: [

                              IconButton(
                                onPressed: () {
                                  editarMascota(mascota);
                                },
                                icon: const Icon(
                                  Icons.edit,
                                  color: Colors.blue,
                                ),
                              ),

                              IconButton(
                               onPressed: () {
                              eliminarMascota(mascota);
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

  void filtrarMascotas(String texto) {
    setState(() {
      mascotasFiltradas = mascotas.where((mascota) {
        return mascota["nombre"]
            .toString()
            .toLowerCase()
            .contains(texto.toLowerCase());
      }).toList();
    });
  }

  void mostrarFormulario() {

    nombreController.clear();
    razaController.clear();
    zonaController.clear();
    estadoController.clear();

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            "Registrar Mascota",
          ),

          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
                  controller: nombreController,
                  decoration: const InputDecoration(
                    labelText: "Nombre",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: razaController,
                  decoration: const InputDecoration(
                    labelText: "Raza",
                  ),
                ),
                const SizedBox(height: 10),

TextField(
  controller: sexoController,
  decoration: const InputDecoration(
    labelText: "Sexo",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: edadController,
  decoration: const InputDecoration(
    labelText: "Edad",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: colorController,
  decoration: const InputDecoration(
    labelText: "Color",
  ),
),

                const SizedBox(height: 10),

                TextField(
                  controller: zonaController,
                  decoration: const InputDecoration(
                    labelText: "Zona",
                  ),
                ),

                const SizedBox(height: 10),

                TextField(
                  controller: estadoController,
                  decoration: const InputDecoration(
                    labelText: "Estado",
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
              child: const Text("Cancelar"),
            ),

            ElevatedButton(
              onPressed: () async {

  try {

    await apiService.crearMascota({
      "nombre": nombreController.text,
      "raza": razaController.text,
      "sexo": sexoController.text,
      "edad": edadController.text,
      "color": colorController.text,
      "zona": zonaController.text,
      "estado": estadoController.text,
      "foto": "",
    });

    await cargarMascotas();

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Mascota registrada correctamente",
        ),
      ),
    );

  } catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Error: $e",
        ),
      ),
    );

  }
},
              child: const Text("Guardar"),
            ),
          ],
        );
      },
    );
  }

  void editarMascota(
      Map<String, dynamic> mascota) {

    nombreController.text = mascota["nombre"];
    razaController.text = mascota["raza"];
    zonaController.text = mascota["zona"];
    estadoController.text = mascota["estado"];
    sexoController.text = mascota["sexo"];
edadController.text = mascota["edad"];
colorController.text = mascota["color"];

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            "Editar Mascota",
          ),

          content: SizedBox(
            width: 400,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [

                TextField(
  controller: nombreController,
  decoration: const InputDecoration(
    labelText: "Nombre",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: razaController,
  decoration: const InputDecoration(
    labelText: "Raza",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: sexoController,
  decoration: const InputDecoration(
    labelText: "Sexo",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: edadController,
  decoration: const InputDecoration(
    labelText: "Edad",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: colorController,
  decoration: const InputDecoration(
    labelText: "Color",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: zonaController,
  decoration: const InputDecoration(
    labelText: "Zona",
  ),
),

const SizedBox(height: 10),

TextField(
  controller: estadoController,
  decoration: const InputDecoration(
    labelText: "Estado",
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
              child: const Text("Cancelar"),
            ),

            ElevatedButton(
              onPressed: () async {

  try {

    await apiService.editarMascota(
      mascota['id'],
      {
        "nombre": nombreController.text,
        "raza": razaController.text,
        "sexo": sexoController.text,
        "edad": edadController.text,
        "color": colorController.text,
        "zona": zonaController.text,
        "estado": estadoController.text,
        "foto": mascota["foto"] ?? "",
      },
    );

    await cargarMascotas();

    Navigator.pop(context);

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text(
          "Mascota actualizada correctamente",
        ),
      ),
    );

  } catch (e) {

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          "Error: $e",
        ),
      ),
    );

  }

},
              child: const Text("Actualizar"),
            ),
          ],
        );
      },
    );
  }

  void eliminarMascota(
      Map<String, dynamic> mascota) {

    showDialog(
      context: context,
      builder: (context) {

        return AlertDialog(
          title: const Text(
            "Eliminar Mascota",
          ),

          content: const Text(
            "¿Desea eliminar este registro?",
          ),

          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancelar"),
            ),

            ElevatedButton(
  onPressed: () async {

    try {

      await apiService.eliminarMascota(
        mascota['id'],
      );

      await cargarMascotas();

      Navigator.pop(context);

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Mascota eliminada',
          ),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Error: $e',
          ),
        ),
      );

    }

  },
  child: const Text("Eliminar"),
),
          ],
        );
      },
    );
  }
  Widget resumenCard(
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
          radius: 25,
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

            Text(
              titulo,
              style: const TextStyle(
                color: Colors.grey,
              ),
            ),

            Text(
              cantidad,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        )
      ],
    ),
  );
}
}