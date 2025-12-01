class Incidencia {
  final String id;
  final String equipoId;
  final String descripcion;
  final String prioridad;
  final String estado;

  Incidencia({
    required this.id,
    required this.equipoId,
    required this.descripcion,
    this.prioridad = 'media',
    this.estado = 'abierta',
  });
}
