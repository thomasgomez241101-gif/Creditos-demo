import 'dart:math';

class CreditOption {
  final String nombre;
  final double monto;
  final int cuotas;
  final double tna; // tasa nominal anual, ej: 0.95 = 95%
  final int horasAcreditacion;

  const CreditOption({
    required this.nombre,
    required this.monto,
    required this.cuotas,
    required this.tna,
    required this.horasAcreditacion,
  });

  /// Cuota fija con sistema francés.
  double get valorCuota {
    final i = tna / 12;
    return (monto * i / (1 - pow(1 + i, -cuotas))).toDouble();
  }

  String get acreditacion => 'En $horasAcreditacion hs';
}

// DEMO: valores inventados, sin validez contractual.
const demoOptions = <CreditOption>[
  CreditOption(
    nombre: 'Crédito Express',
    monto: 500000,
    cuotas: 12,
    tna: 1.20,
    horasAcreditacion: 24,
  ),
  CreditOption(
    nombre: 'Crédito Plus',
    monto: 1500000,
    cuotas: 24,
    tna: 0.95,
    horasAcreditacion: 48,
  ),
  CreditOption(
    nombre: 'Crédito Flex',
    monto: 3000000,
    cuotas: 36,
    tna: 0.80,
    horasAcreditacion: 72,
  ),
];
