import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../models/credit_option.dart';

class OptionsScreen extends StatelessWidget {
  final String dni;
  const OptionsScreen({super.key, required this.dni});

  String get _maskedDni => '••••${dni.substring(dni.length - 3)}';

  @override
  Widget build(BuildContext context) {
    final money =
        NumberFormat.currency(locale: 'es_AR', symbol: r'$', decimalDigits: 0);
    final options = [...demoOptions]
      ..sort((a, b) => a.horasAcreditacion.compareTo(b.horasAcreditacion));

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
                  'DNI $_maskedDni',
                  style: TextStyle(color: Colors.grey.shade600),
                ),
                const SizedBox(height: 4),
                const Text(
                  'Elegí cuándo querés recibir el dinero',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 16),
                for (final o in options)
                  _OptionCard(option: o, money: money),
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
                Text(option.nombre,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700)),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.bolt, size: 14, color: primary),
                      const SizedBox(width: 4),
                      Text(option.acreditacion,
                          style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: primary)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              money.format(option.monto),
              style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              '${option.cuotas} cuotas de ${money.format(option.valorCuota)}',
              style: TextStyle(color: Colors.grey.shade700),
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => showDialog<void>(
                  context: context,
                  builder: (_) => AlertDialog(
                    title: const Text('¡Listo!'),
                    content: Text(
                        'Esto es una demo. En la versión real, un asesor te contactaría para avanzar con el ${option.nombre}.'),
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
