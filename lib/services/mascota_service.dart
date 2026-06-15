import '../data/mascotas_data.dart';
import '../models/mascota.dart';

class MascotaService {

  List<Mascota> obtenerMascotas() {
    return mascotasDemo;
  }

}