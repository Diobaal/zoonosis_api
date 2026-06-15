import 'package:flutter/material.dart';
import '../services/api_service.dart';

class TestApiPage extends StatefulWidget {
  const TestApiPage({super.key});

  @override
  State<TestApiPage> createState() =>
      _TestApiPageState();
}

class _TestApiPageState extends State<TestApiPage> {
  final ApiService apiService = ApiService();

  List<dynamic> mascotas = [];
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    cargarMascotas();
  }

  Future<void> cargarMascotas() async {
    setState(() {
      isLoading = true;
      errorMessage = null;
    });

    try {
      final datos = await apiService.obtenerMascotas();

      print('DATOS RECIBIDOS:');
      print(datos);

      setState(() {
        mascotas = datos;
      });
    } catch (e) {
      print('ERROR:');
      print(e);
      setState(() {
        errorMessage = e.toString();
      });
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Prueba API'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: isLoading
            ? const Center(child: CircularProgressIndicator())
            : errorMessage != null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline,
                            color: Colors.red, size: 48),
                        const SizedBox(height: 12),
                        Text(
                          'Error al cargar mascotas:',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(errorMessage!),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: cargarMascotas,
                          child: const Text('Reintentar'),
                        ),
                      ],
                    ),
                  )
                : mascotas.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: const [
                            Icon(Icons.list_alt, size: 48),
                            SizedBox(height: 12),
                            Text('No se encontraron mascotas'),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: mascotas.length,
                        itemBuilder: (context, index) {
                          final mascota = mascotas[index];
                          final nombre = mascota['nombre']?.toString() ??
                              'Nombre no disponible';
                          final raza = mascota['raza']?.toString() ??
                              'Raza no disponible';

                          return ListTile(
                            title: Text(nombre),
                            subtitle: Text(raza),
                          );
                        },
                      ),
      ),
    );
  }
}
