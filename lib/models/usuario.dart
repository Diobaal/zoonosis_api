class Usuario {
  final int? id;
  final String nombre;
  final String correo;
  final String rol;
  final String estado;

  Usuario({
    this.id,
    required this.nombre,
    required this.correo,
    required this.rol,
    required this.estado,
  });

  factory Usuario.fromJson(
      Map<String, dynamic> json) {
    return Usuario(
      id: json['id'],
      nombre: json['nombre'],
      correo: json['correo'],
      rol: json['rol'],
      estado: json['estado'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'correo': correo,
      'rol': rol,
      'estado': estado,
    };
  }
}