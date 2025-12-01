class Incidencia {
  final String id;
  final String equipoId;
  final String descripcion;
  final String prioridad;

  Incidencia({
    required this.id,
    required this.equipoId,
    required this.descripcion,
    required this.prioridad,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'equipoId': equipoId,
      'descripcion': descripcion,
      'prioridad': prioridad,
    };
  }

  factory Incidencia.fromMap(Map<String, dynamic> map) {
    return Incidencia(
      id: map['id'],
      equipoId: map['equipoId'],
      descripcion: map['descripcion'],
      prioridad: map['prioridad'],
    );
  }
}
