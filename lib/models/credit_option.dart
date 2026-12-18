/// Cantidad de cuotas fijas en las que se divide el total.
const int kCuotas = 36;

class CreditOption {
  final int dias; // plazo de acreditación en días
  final double monto; // monto a financiar
  final double tasa; // porcentaje directo sobre el monto, ej: 0.429 = 42,9%

  const CreditOption({
    required this.dias,
    required this.monto,
    required this.tasa,
  });

  /// Interés que se suma de entrada: monto * tasa.
  double get interes => monto * tasa;

  /// Monto + interés.
  double get total => monto + interes;

  /// Total dividido en cuotas fijas.
  double get valorCuota => total / kCuotas;

  String get plazo => '$dias días';

  /// Ej: 0.429 -> "42,9%"
  String get tasaLabel =>
      '${(tasa * 100).toStringAsFixed(1).replaceAll('.', ',')}%';
}

// Plazos y tasas de la demo. Para cambiarlos, editá esta lista.
List<CreditOption> buildDemoOptions(double monto) => [
      CreditOption(dias: 45, monto: monto, tasa: 0.429),
      CreditOption(dias: 60, monto: monto, tasa: 0.359),
      CreditOption(dias: 90, monto: monto, tasa: 0.275),
      CreditOption(dias: 120, monto: monto, tasa: 0.185),
    ];
