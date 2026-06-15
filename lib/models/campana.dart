class Campana {
  final int? id;
  final String titulo;
  final String lugar;
  final String fecha;
  final String estado;

  Campana({
    this.id,
    required this.titulo,
    required this.lugar,
    required this.fecha,
    required this.estado,
  });

  factory Campana.fromJson(
      Map<String, dynamic> json) {
    return Campana(
      id: json['id'],
      titulo: json['titulo'],
      lugar: json['lugar'],
      fecha: json['fecha'],
      estado: json['estado'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'titulo': titulo,
      'lugar': lugar,
      'fecha': fecha,
      'estado': estado,
    };
  }
}