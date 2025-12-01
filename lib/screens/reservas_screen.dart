import 'package:flutter/material.dart';
import '../models/reserva.dart';
import '../models/equipo.dart';

class ReservasScreen extends StatefulWidget {
  const ReservasScreen({super.key});

  @override
  State<ReservasScreen> createState() => _ReservasScreenState();
}

class _ReservasScreenState extends State<ReservasScreen> {
  final List<Reserva> _reservas = [];
  final List<Equipo> _equipos = [
    Equipo(id: 'e1', nombre: 'Estación Total Leica TS06', tipo: 'Estación Total'),
    Equipo(id: 'e2', nombre: 'GPS Trimble R10', tipo: 'GPS'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Reservas')),
      floatingActionButton: FloatingActionButton(
        onPressed: _openForm,
        child: const Icon(Icons.add),
      ),
      body: _reservas.isEmpty
          ? const Center(child: Text('No hay reservas. Presiona + para crear una.'))
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _reservas.length,
              itemBuilder: (_, i) {
                final r = _reservas[i];
                final eq = _equipos.firstWhere((e) => e.id == r.equipoId, orElse: () => _equipos[0]);
                return Card(
                  child: ListTile(
                    title: Text(eq.nombre),
                    subtitle: Text('${_formatDate(r.inicio)} → ${_formatDate(r.fin)}'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                );
              },
            ),
    );
  }

  String _formatDate(DateTime d) => '${d.year}-${d.month.toString().padLeft(2,'0')}-${d.day.toString().padLeft(2,'0')}';

  void _openForm() {
    String? selected;
    DateTime inicio = DateTime.now();
    DateTime fin = DateTime.now().add(const Duration(days: 1));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom, left: 16, right: 16, top: 18),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const Text('Nueva Reserva', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Equipo'),
              items: _equipos.map((e) => DropdownMenuItem(value: e.id, child: Text(e.nombre))).toList(),
              onChanged: (v) => selected = v,
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    readOnly: true,
                    decoration: InputDecoration(labelText: 'Inicio', hintText: _formatDate(inicio)),
                    onTap: () async {
                      final d = await showDatePicker(context: ctx, initialDate: inicio, firstDate: DateTime.now().subtract(const Duration(days: 365)), lastDate: DateTime.now().add(const Duration(days: 3650)));
                      if (d != null) setState(() => inicio = d);
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    readOnly: true,
                    decoration: InputDecoration(labelText: 'Fin', hintText: _formatDate(fin)),
                    onTap: () async {
                      final d = await showDatePicker(context: ctx, initialDate: fin, firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 3650)));
                      if (d != null) setState(() => fin = d);
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (selected == null) return;
                      final r = Reserva(id: DateTime.now().millisecondsSinceEpoch.toString(), equipoId: selected!, inicio: inicio, fin: fin);
                      setState(() => _reservas.add(r));
                      Navigator.pop(ctx);
                    },
                    child: const Text('Guardar'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
          ]),
        );
      },
    );
  }
}
