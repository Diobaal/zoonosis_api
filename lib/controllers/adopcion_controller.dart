import '../models/adopcion.dart';
import '../services/adopcion_service.dart';

class AdopcionController {
  final AdopcionService _service =
      AdopcionService();

  List<Adopcion> obtenerAdopciones() {
    return _service.obtenerAdopciones();
  }
}