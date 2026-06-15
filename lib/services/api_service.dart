import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
    'http://localhost:8000/api';

  Future<List<dynamic>> obtenerMascotas() async {
    final url = '$baseUrl/mascotas';
    print('URL CONSULTADA: $url');

    final response = await http.get(
      Uri.parse(url),
    );

    print('RESPUESTA API: ${response.statusCode}');
    print(response.body);

    if (response.statusCode == 200) {
      final decoded = jsonDecode(response.body);

      if (decoded is List) {
        return decoded;
      }

      if (decoded is Map && decoded.containsKey('data')) {
        final data = decoded['data'];
        if (data is List) {
          return data;
        }
      }

      throw Exception('Respuesta inesperada de la API');
    } else {
      throw Exception('Error al cargar mascotas: ${response.statusCode}');
    }
    
  }
  Future<void> crearMascota(
    Map<String, dynamic> mascota) async {

  final response = await http.post(
    Uri.parse('$baseUrl/mascotas'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode(mascota),
  );

  if (response.statusCode != 201) {
    throw Exception(
      'Error al crear mascota',
    );
  }
}
Future<void> eliminarMascota(int id) async {

  final response = await http.delete(
    Uri.parse('$baseUrl/mascotas/$id'),
  );

  if (response.statusCode != 200) {
    throw Exception(
      'Error al eliminar mascota',
    );
  }
}
Future<void> editarMascota(
  int id,
  Map<String, dynamic> mascota,
) async {

  final response = await http.put(
    Uri.parse('$baseUrl/mascotas/$id'),
    headers: {
      'Content-Type': 'application/json',
    },
    body: jsonEncode(mascota),
  );

  if (response.statusCode != 200) {
    throw Exception(
      'Error al editar mascota',
    );
  }
}
}
