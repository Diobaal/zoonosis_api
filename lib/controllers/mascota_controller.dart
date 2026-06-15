import '../models/mascota.dart';
import '../services/mascota_service.dart';

class MascotaController {
  final MascotaService _service = MascotaService();

  List<Mascota> obtenerMascotas() {
    return _service.obtenerMascotas();
  }
}