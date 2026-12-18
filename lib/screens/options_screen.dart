import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/credit_option.dart';
import '../models/vehicle.dart';

class OptionsScreen extends StatelessWidget {
  final String dni;
  final CreditSimulation simulation;
  const OptionsScreen({
    super.key,
    required this.dni,
    required this.simulation,
  });

  String get _maskedDni => '••••${dni.substring(dni.length - 3)}';

  @override
  Widget build(BuildContext context) {
    final money = NumberFormat.currency(
      locale: 'es_AR',
      symbol: r'$',
      decimalDigits: 0,
      customPattern: '\u00A4#,##0',
    );
    final options = [...buildDemoOptions(simulation.montoFinanciar)]
      ..sort((a, b) => a.dias.compareTo(b.dias));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Tus opciones'),
        backgroundColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 520),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              children: [
                Text(
                  'DNI $_maskedDni · ${simulation.vehicle.nombre}',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Elegí el plazo de acreditación',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 4),
                Text(
                  'Monto a financiar: ${money.format(simulation.montoFinanciar)}',
                  style: TextStyle(color: Colors.grey.shade700),
                ),
                const SizedBox(height: 16),
                for (final o in options) _OptionCard(option: o, money: money),
                const SizedBox(height: 8),
                Text(
                  'Simulación de demostración. Los valores no tienen validez contractual.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final CreditOption option;
  final NumberFormat money;
  const _OptionCard({required this.option, required this.money});

  Widget _row(String label, String value, {bool bold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: bold ? 15 : 14,
              fontWeight: bold ? FontWeight.w800 : FontWeight.w500,
              color: bold ? const Color(0xFF111111) : Colors.grey.shade700,
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: bold ? 18 : 14,
              fontWeight: bold ? FontWeight.w900 : FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  option.plazo,
                  style: const TextStyle(
                      fontSize: 28, fontWeight: FontWeight.w900),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Interés ${option.tasaLabel}',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                      color: primary,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            _row('Monto a financiar', money.format(option.monto)),
            _row('Interés', money.format(option.interes)),
            Divider(height: 20, color: Colors.grey.shade300),
            _row('Total a pagar', money.format(option.total)),
            const SizedBox(height: 6),
            _row('$kCuotas cuotas de', money.format(option.valorCuota),
                bold: true),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('Informe enviado'),
                    content: const Text('Aprobación pendiente desde terminal.'),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Cerrar'),
                      ),
                    ],
                  ),
                ),
                child: const Text('Solicitar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
