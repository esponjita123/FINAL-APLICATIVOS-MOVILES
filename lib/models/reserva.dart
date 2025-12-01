class Reserva {
  final String id;
  final String equipoId;
  final DateTime inicio;
  final DateTime fin;
  final String justificante;

  Reserva({
    required this.id,
    required this.equipoId,
    required this.inicio,
    required this.fin,
    this.justificante = '',
  });
}
