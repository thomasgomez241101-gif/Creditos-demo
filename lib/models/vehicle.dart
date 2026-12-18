/// Porcentaje del valor del vehículo sobre el que se calcula el monto base.
/// Cambialo acá si algún día varía.
const double kPorcentajeBase = 0.13;

class Vehicle {
  final String nombre;
  final double precio; // precio oficial
  const Vehicle(this.nombre, this.precio);

  /// Primera palabra del nombre: MOBI, ARGO, CRONOS, etc.
  String get modelo => nombre.split(' ').first;
}

class CreditSimulation {
  final Vehicle vehicle;
  final double aporte; // capital propio que descuenta del monto base
  const CreditSimulation({required this.vehicle, this.aporte = 0});

  double get base13 => vehicle.precio * kPorcentajeBase;
  double get montoFinanciar => base13 - aporte;
}

// Lista de precios DICIEMBRE 2026 (precio oficial).
const vehicles = <Vehicle>[
  Vehicle('MOBI TREEKING 1.0', 31540000),
  Vehicle('ARGO DRIVE 1.3 MT', 38570000),
  Vehicle('ARGO DRIVE 1.3 CVT', 40220000),
  Vehicle('600 HYBRID 1.2 eDCT', 49340000),
  Vehicle('CRONOS LIKE 1.3', 40400000),
  Vehicle('CRONOS DRIVE 1.3 DRIVE PLUS', 42460000),
  Vehicle('CRONOS DRIVE 1.3 CVT', 48460000),
  Vehicle('CRONOS PRECISION CVT 1.3', 49020000),
  Vehicle('PULSE DRIVE 1.3 MT', 48460000),
  Vehicle('PULSE DRIVE 1.3 CVT', 49150000),
  Vehicle('PULSE AUDACE 1.0 CVT', 51550000),
  Vehicle('PULSE IMPETUS 1.0 CVT', 53320000),
  Vehicle('PULSE ABARTH TURBO 270 AT6', 54310000),
  Vehicle('FASTBACK TURBO 270 AT6', 59850000),
  Vehicle('FASTBACK ABARTH TURBO 270 AT6', 60310000),
  Vehicle('FIORINO ENDURANCE 1.3', 38040000),
  Vehicle('STRADA FREEDOM CS 1.3 MT', 41300000),
  Vehicle('STRADA FREEDOM CD 1.3 MT', 48820000),
  Vehicle('STRADA VOLCANO 1.3 CVT', 51100000),
  Vehicle('STRADA ULTRA 1.0 CVT', 57060000),
  Vehicle('TORO FREEDOM 1.3 T 4X2', 61430000),
  Vehicle('TORO VOLCANO 1.3 T 4X2', 66300000),
  Vehicle('TORO VOLCANO 2.2 4X4 TD', 69390000),
  Vehicle('TITANO ENDURANCE MT 4X4', 65470000),
  Vehicle('TITANO FREEDOM MT 4X4', 72080000),
  Vehicle('TITANO FREEDOM PLUS AT 4X4', 72510000),
  Vehicle('TITANO RANCH AT 4X4', 75990000),
];
