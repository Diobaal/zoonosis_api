class Denuncia {
  final int? id;
  final String categoria;
  final String descripcion;
  final String prioridad;
  final String estado;
  final String fecha;

  Denuncia({
    this.id,
    required this.categoria,
    required this.descripcion,
    required this.prioridad,
    required this.estado,
    required this.fecha,
  });

  factory Denuncia.fromJson(
      Map<String, dynamic> json) {
    return Denuncia(
      id: json['id'],
      categoria: json['categoria'],
      descripcion: json['descripcion'],
      prioridad: json['prioridad'],
      estado: json['estado'],
      fecha: json['fecha'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'categoria': categoria,
      'descripcion': descripcion,
      'prioridad': prioridad,
      'estado': estado,
      'fecha': fecha,
    };
  }
}