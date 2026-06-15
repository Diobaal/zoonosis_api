class Mascota {
  final int? id;
  final String nombre;
  final String raza;
  final String sexo;
  final String edad;
  final String color;
  final String zona;
  final String estado;
  final String foto;
  final String fechaRegistro;

  Mascota({
    this.id,
    required this.nombre,
    required this.raza,
    required this.sexo,
    required this.edad,
    required this.color,
    required this.zona,
    required this.estado,
    required this.foto,
    required this.fechaRegistro,
  });

  factory Mascota.fromJson(Map<String, dynamic> json) {
    return Mascota(
      id: json['id'],
      nombre: json['nombre'],
      raza: json['raza'],
      sexo: json['sexo'],
      edad: json['edad'],
      color: json['color'],
      zona: json['zona'],
      estado: json['estado'],
      foto: json['foto'],
      fechaRegistro: json['fecha_registro'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nombre': nombre,
      'raza': raza,
      'sexo': sexo,
      'edad': edad,
      'color': color,
      'zona': zona,
      'estado': estado,
      'foto': foto,
      'fecha_registro': fechaRegistro,
    };
  }
}