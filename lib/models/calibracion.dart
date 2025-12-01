class Calibracion {
  final String id;
  final String equipoId;
  final DateTime fecha;
  final String tecnico;
  final String resultado;

  Calibracion({
    required this.id,
    required this.equipoId,
    required this.fecha,
    required this.tecnico,
    this.resultado = '',
  });
}
