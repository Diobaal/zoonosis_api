class Adopcion {
  final int? id;
  final String nombre;
  final String raza;
  final String edad;
  final String solicitante;
  final String estado;

  Adopcion({
    this.id,
    required this.nombre,
    required this.raza,
    required this.edad,
    required this.solicitante,
    required this.estado,
  });

  factory Adopcion.fromJson(
      Map<String, dynamic> json) {
    return Adopcion(
      id: json['id'],
      nombre: json['nombre'],
      raza: json['raza'],
      edad: json['edad'],
      solicitante: json['solicitante'],
      estado: json['estado'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'raza': raza,
      'edad': edad,
      'solicitante': solicitante,
      'estado': estado,
    };
  }
}