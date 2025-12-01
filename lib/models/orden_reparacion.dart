class OrdenReparacion {
  final String id;
  final String incidenciaId;
  final String descripcion;
  final String estado;

  OrdenReparacion({
    required this.id,
    required this.incidenciaId,
    required this.descripcion,
    this.estado = 'creada',
  });
}
