import '../models/usuario.dart';
import '../services/usuario_service.dart';

class UsuarioController {
  final UsuarioService _service =
      UsuarioService();

  List<Usuario> obtenerUsuarios() {
    return _service.obtenerUsuarios();
  }
}