class Equipo {
  final String id;
  final String nombre;
  final String tipo;
  final bool bloqueado;
  final List<String> accesorios;
  final String condiciones;

  Equipo({
    required this.id,
    required this.nombre,
    required this.tipo,
    this.bloqueado = false,
    this.accesorios = const [],
    this.condiciones = '',
  });
}
