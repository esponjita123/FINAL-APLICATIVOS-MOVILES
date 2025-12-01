import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Widget _card(
    BuildContext ctx,
    IconData icon,
    String title,
    String subtitle,
    String route,
  ) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(ctx, route),
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [
              Color(0xFFFFFFFF),
              Color(0xFFF6F7FB),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(14),
          boxShadow: const [
            BoxShadow(
              color: Color(0x1A000000),
              blurRadius: 8,
              offset: Offset(0, 4),
            )
          ],
        ),
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: const Color(0xFF0B2545),
              child: Icon(icon, size: 26, color: Color(0xFFD4A76A)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(ctx).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: Theme.of(ctx).textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: Color(0xFF8A8F98)),
          ],
        ),
      ),
    );
  }

  Widget _space() => const SizedBox(height: 12);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TopograLoan')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 6),

            /// Inventario de equipos (fichas técnicas)
            _card(
              context,
              Icons.device_hub,
              'Equipos',
              'Inventario, fichas técnicas y estado',
              '/equipos',
            ),
            _space(),

            /// Reservas (HU-C1, RF1, RF3)
            _card(
              context,
              Icons.calendar_month,
              'Reservas',
              'Programar préstamos por proyecto',
              '/reservas',
            ),
            _space(),

            /// Calibraciones (HU-C3, HU-C4, HU-E1)
            _card(
              context,
              Icons.tune,
              'Calibraciones',
              'Registro e historial por equipo',
              '/calibraciones',
            ),
            _space(),

            /// Incidencias (RF6)
            _card(
              context,
              Icons.report_problem,
              'Incidencias',
              'Reportes, fallos y bloqueos',
              '/incidencias',
            ),
            _space(),

            /// Reparaciones (HU-E4)
            _card(
              context,
              Icons.build_circle,
              'Reparaciones',
              'Órdenes y seguimiento técnico',
              '/reparaciones',
            ),
          ],
        ),
      ),
    );
  }
}
