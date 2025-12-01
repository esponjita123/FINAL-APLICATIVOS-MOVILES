import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/calibracion.dart';

class CalibracionesScreen extends StatefulWidget {
  const CalibracionesScreen({super.key});

  @override
  State<CalibracionesScreen> createState() => _CalibracionesScreenState();
}

class _CalibracionesScreenState extends State<CalibracionesScreen> {
  final CollectionReference calibracionesRef =
      FirebaseFirestore.instance.collection('calibraciones');

  // Controladores para agregar nuevas calibraciones
  final TextEditingController _equipoCtrl = TextEditingController();
  final TextEditingController _tecnicoCtrl = TextEditingController();
  final TextEditingController _resultadoCtrl = TextEditingController();

  Future<void> _agregarCalibracion() async {
    if (_equipoCtrl.text.isEmpty ||
        _tecnicoCtrl.text.isEmpty ||
        _resultadoCtrl.text.isEmpty) {
      return;
    }

    await calibracionesRef.add({
      'equipoId': _equipoCtrl.text.trim(),
      'tecnico': _tecnicoCtrl.text.trim(),
      'resultado': _resultadoCtrl.text.trim(),
      'fecha': DateTime.now(),
    });

    _equipoCtrl.clear();
    _tecnicoCtrl.clear();
    _resultadoCtrl.clear();

    Navigator.pop(context);
  }

  void _mostrarFormulario() {
    showDialog(
      context: context,
      builder: (_) {
        return AlertDialog(
          title: const Text("Nueva Calibración"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: _equipoCtrl, decoration: const InputDecoration(labelText: "ID del Equipo")),
              TextField(controller: _tecnicoCtrl, decoration: const InputDecoration(labelText: "Técnico")),
              TextField(controller: _resultadoCtrl, decoration: const InputDecoration(labelText: "Resultado (OK, Fallo, etc.)")),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancelar")),
            ElevatedButton(onPressed: _agregarCalibracion, child: const Text("Guardar")),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Calibraciones')),
      body: StreamBuilder<QuerySnapshot>(
        stream: calibracionesRef.orderBy('fecha', descending: true).snapshots(),
        builder: (_, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];

          if (docs.isEmpty) {
            return const Center(child: Text("No hay calibraciones registradas"));
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: docs.length,
            itemBuilder: (_, index) {
              final data = docs[index].data() as Map<String, dynamic>;

              final fecha = (data['fecha'] as Timestamp).toDate();
              final formatoFecha = fecha.toString().split(' ')[0];

              return Card(
                child: ListTile(
                  title: Text('Equipo: ${data['equipoId']}'),
                  subtitle: Text('Fecha: $formatoFecha • Técnico: ${data['tecnico']}'),
                  trailing: Text(data['resultado']),
                ),
              );
            },
          );
        },
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: _mostrarFormulario,
        child: const Icon(Icons.add),
      ),
    );
  }
}
