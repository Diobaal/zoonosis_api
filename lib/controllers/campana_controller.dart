import '../models/campana.dart';
import '../services/campana_service.dart';

class CampanaController {
  final CampanaService _service =
      CampanaService();

  List<Campana> obtenerCampanas() {
    return _service.obtenerCampanas();
  }
}