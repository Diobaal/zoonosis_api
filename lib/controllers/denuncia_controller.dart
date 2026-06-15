import '../models/denuncia.dart';
import '../services/denuncia_service.dart';

class DenunciaController {
  final DenunciaService _service =
      DenunciaService();

  List<Denuncia> obtenerDenuncias() {
    return _service.obtenerDenuncias();
  }
}