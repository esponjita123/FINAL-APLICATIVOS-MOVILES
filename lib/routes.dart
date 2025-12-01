import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/equipos_screen.dart';
import 'screens/reservas_screen.dart';
import 'screens/calibraciones_screen.dart';
import 'screens/incidencias_screen.dart';
import 'screens/reparaciones_screen.dart';

final Map<String, WidgetBuilder> appRoutes = {
  '/': (_) => const HomeScreen(),
  '/equipos': (_) => const EquiposScreen(),
  '/reservas': (_) => const ReservasScreen(),
  '/calibraciones': (_) => const CalibracionesScreen(),
  '/reparaciones': (_) => const ReparacionesScreen(),
};
