import 'package:flutter/material.dart';
import '../models/orden_reparacion.dart';

class ReparacionesScreen extends StatefulWidget {
  const ReparacionesScreen({super.key});

  @override
  State<ReparacionesScreen> createState() => _ReparacionesScreenState();
}

class _ReparacionesScreenState extends State<ReparacionesScreen> {
  final List<OrdenReparacion> _ords = [
    OrdenReparacion(id: 'o1', incidenciaId: 'i1', descripcion: 'Revisión encoder', estado: 'en_progreso'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Órdenes de reparación')),
      floatingActionButton: FloatingActionButton(
        onPressed: _add,
        child: const Icon(Icons.add_box),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _ords.length,
        itemBuilder: (_, i) {
          final o = _ords[i];
          return Card(
            child: ListTile(
              title: Text('Orden ${o.id}'),
              subtitle: Text(o.descripcion),
              trailing: Text(o.estado.replaceAll('_', ' ')),
            ),
          );
        },
      ),
    );
  }

  void _add() {
    final id = DateTime.now().millisecondsSinceEpoch.toString();
    setState(() => _ords.add(OrdenReparacion(id: id, incidenciaId: 'i1', descripcion: 'Nueva orden', estado: 'creada')));
  }
}
