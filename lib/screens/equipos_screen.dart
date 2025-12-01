import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/equipo.dart';

class EquiposScreen extends StatefulWidget {
  const EquiposScreen({super.key});

  @override
  State<EquiposScreen> createState() => _EquiposScreenState();
}

class _EquiposScreenState extends State<EquiposScreen> {
  final CollectionReference equiposRef =
      FirebaseFirestore.instance.collection('equipos');

  // CONTROLADORES
  final TextEditingController _nombreCtrl = TextEditingController();
  final TextEditingController _marcaCtrl = TextEditingController();
  final TextEditingController _modeloCtrl = TextEditingController();
  final TextEditingController _numSerieCtrl = TextEditingController();
  final TextEditingController _condicionesCtrl = TextEditingController();

  // Dropdowns
  String _tipo = "Estación Total";
  String _estado = "Disponible";

  // Multi selección de accesorios
  List<String> accesoriosDisponibles = [
    "Trípode",
    "Prisma",
    "Batería",
    "Cargador",
    "Controladora",
    "Antena GPS",
    "Cable USB",
    "Bastón"
  ];

  List<String> accesoriosSeleccionados = [];

  // GUARDAR EQUIPO EN FIRESTORE
  Future<void> _guardarEquipo() async {
    if (_nombreCtrl.text.isEmpty ||
        _marcaCtrl.text.isEmpty ||
        _modeloCtrl.text.isEmpty ||
        _numSerieCtrl.text.isEmpty ||
        accesoriosSeleccionados.isEmpty) {
      return;
    }

    await equiposRef.add({
      'nombre': _nombreCtrl.text.trim(),
      'tipo': _tipo,
      'marca': _marcaCtrl.text.trim(),
      'modelo': _modeloCtrl.text.trim(),
      'numeroSerie': _numSerieCtrl.text.trim(),
      'accesorios': accesoriosSeleccionados,
      'condicionesUso': _condicionesCtrl.text.trim(),
      'bloqueado': false,
      'estado': _estado,
      'requiereCalibracion': false,
      'fechaUltimaCalibracion': null,
      'proyectoAsignado': null,
    });

    _nombreCtrl.clear();
    _marcaCtrl.clear();
    _modeloCtrl.clear();
    _numSerieCtrl.clear();
    _condicionesCtrl.clear();
    accesoriosSeleccionados.clear();

    Navigator.pop(context);
  }

  // FORMULARIO
  void _mostrarFormularioNuevoEquipo() {
    showModalBottomSheet(
      isScrollControlled: true,
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 18,
            right: 18,
            top: 18,
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const Text(
                  "Registrar Nuevo Equipo",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                // Nombre
                TextField(
                  controller: _nombreCtrl,
                  decoration: const InputDecoration(labelText: "Nombre del equipo"),
                ),

                // Tipo
                DropdownButtonFormField(
                  value: _tipo,
                  items: const [
                    DropdownMenuItem(value: "Estación Total", child: Text("Estación Total")),
                    DropdownMenuItem(value: "GPS", child: Text("GPS")),
                    DropdownMenuItem(value: "Nivel", child: Text("Nivel")),
                  ],
                  onChanged: (value) => setState(() => _tipo = value!),
                  decoration: const InputDecoration(labelText: "Tipo"),
                ),

                // Marca
                TextField(
                  controller: _marcaCtrl,
                  decoration: const InputDecoration(labelText: "Marca"),
                ),

                // Modelo
                TextField(
                  controller: _modeloCtrl,
                  decoration: const InputDecoration(labelText: "Modelo"),
                ),

                // Número de serie
                TextField(
                  controller: _numSerieCtrl,
                  decoration: const InputDecoration(labelText: "Número de Serie"),
                ),

                // Estado
                DropdownButtonFormField(
                  value: _estado,
                  items: const [
                    DropdownMenuItem(value: "Disponible", child: Text("Disponible")),
                    DropdownMenuItem(value: "Prestado", child: Text("Prestado")),
                    DropdownMenuItem(value: "Mantenimiento", child: Text("Mantenimiento")),
                    DropdownMenuItem(value: "Reparación", child: Text("Reparación")),
                  ],
                  onChanged: (value) => setState(() => _estado = value!),
                  decoration: const InputDecoration(labelText: "Estado"),
                ),

                const SizedBox(height: 10),

                // ACCESORIOS MULTISELECT
                Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Accesorios", style: TextStyle(fontWeight: FontWeight.w600)),
                ),
                Wrap(
                  spacing: 6,
                  children: accesoriosDisponibles.map((acc) {
                    final selected = accesoriosSeleccionados.contains(acc);
                    return FilterChip(
                      label: Text(acc),
                      selected: selected,
                      onSelected: (value) {
                        setState(() {
                          value
                              ? accesoriosSeleccionados.add(acc)
                              : accesoriosSeleccionados.remove(acc);
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 12),

                // Condiciones uso
                TextField(
                  controller: _condicionesCtrl,
                  decoration: const InputDecoration(labelText: "Condiciones de uso"),
                  maxLines: 2,
                ),

                const SizedBox(height: 20),

                ElevatedButton.icon(
                  onPressed: _guardarEquipo,
                  icon: const Icon(Icons.save),
                  label: const Text("Guardar Equipo"),
                  style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 45)),
                ),

                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }

  // UI PRINCIPAL
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Equipos')),
      body: StreamBuilder<QuerySnapshot>(
        stream: equiposRef.snapshots(),
        builder: (_, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No hay equipos registrados."));
          }

          final docs = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (_, i) {
              final data = docs[i].data() as Map<String, dynamic>;

              final equipo = Equipo(
                id: docs[i].id,
                nombre: data['nombre'] ?? 'Sin nombre',
                tipo: data['tipo'] ?? '',
                accesorios: List<String>.from(data['accesorios'] ?? []),
                condiciones: data['condicionesUso'] ?? '',
                bloqueado: data['bloqueado'] ?? false,
              );

              return Card(
                child: ListTile(
                  title: Text(equipo.nombre),
                  subtitle: Text("${equipo.tipo} • ${equipo.accesorios.join(', ')}"),
                  trailing: equipo.bloqueado
                      ? const Text("Bloqueado", style: TextStyle(color: Colors.red))
                      : const Icon(Icons.chevron_right),
                  onTap: () => _showDetail(context, equipo),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarFormularioNuevoEquipo,
        child: const Icon(Icons.add),
      ),
    );
  }

  // DETALLES
  void _showDetail(BuildContext context, Equipo e) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(e.nombre, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("Tipo: ${e.tipo}"),
            Text("Accesorios: ${e.accesorios.join(', ')}"),
            Text("Condiciones: ${e.condiciones}"),
          ],
        ),
      ),
    );
  }
}
