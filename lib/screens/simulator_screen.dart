import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

import '../models/vehicle.dart';
import 'dni_screen.dart';

class SimulatorScreen extends StatefulWidget {
  const SimulatorScreen({super.key});

  @override
  State<SimulatorScreen> createState() => _SimulatorScreenState();
}

class _SimulatorScreenState extends State<SimulatorScreen> {
  final _money = NumberFormat.currency(
    locale: 'es_AR',
    symbol: r'$',
    decimalDigits: 0,
    customPattern: '\u00A4#,##0',
  );
  final _aporteController = TextEditingController();
  Vehicle? _vehicle;
  bool _financiaTodo = true;

  @override
  void dispose() {
    _aporteController.dispose();
    super.dispose();
  }

  double get _aporte =>
      _financiaTodo ? 0 : (double.tryParse(_aporteController.text) ?? 0);

  CreditSimulation? get _simulation {
    final v = _vehicle;
    if (v == null) return null;
    return CreditSimulation(vehicle: v, aporte: _aporte);
  }

  /// Motivo por el que el capital a integrar no es válido (null si está bien).
  String? get _aporteError {
    if (_financiaTodo || _vehicle == null) return null;
    final total = _simulation!.base13;
    if (_aporteController.text.isEmpty) return 'Ingresá el capital a integrar';
    if (_aporte <= 0) return 'El capital debe ser mayor a 0';
    if (_aporte >= total) {
      return 'Debe ser menor a ${_money.format(total)}';
    }
    return null;
  }

  bool get _canContinue => _vehicle != null && _aporteError == null;

  Future<void> _pickVehicle() async {
    final selected = await showModalBottomSheet<Vehicle>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _VehicleSheet(selected: _vehicle, money: _money),
    );
    if (selected != null) setState(() => _vehicle = selected);
  }

  void _continue() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DniScreen(simulation: _simulation!),
      ),
    );
  }

  Widget _row(String label, String value,
      {bool big = false, Color? valueColor}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.baseline,
        textBaseline: TextBaseline.alphabetic,
        children: [
          Flexible(
            child: Text(
              label,
              style: TextStyle(
                fontSize: big ? 16 : 14,
                fontWeight: big ? FontWeight.w800 : FontWeight.w500,
                color: big ? const Color(0xFF111111) : Colors.grey.shade700,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Text(
            value,
            style: TextStyle(
              fontSize: big ? 24 : 15,
              fontWeight: big ? FontWeight.w900 : FontWeight.w600,
              color: valueColor ?? const Color(0xFF111111),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    final sim = _simulation;
    final pct = (kPorcentajeBase * 100).round();
    final aporteErrorText = _aporteController.text.isEmpty ? null : _aporteError;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 32, 24, 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo de texto en dos colores.
                  RichText(
                    text: TextSpan(
                      style: const TextStyle(
                        fontSize: 40,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -1,
                      ),
                      children: [
                        const TextSpan(
                          text: 'Super',
                          style: TextStyle(color: Color(0xFF333333)),
                        ),
                        TextSpan(
                          text: 'Movilidad',
                          style: TextStyle(color: primary),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),

                  // Paso 1: vehículo
                  const _StepTitle(
                      number: 1, text: 'Elegí el vehículo que vas a patentar'),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: _pickVehicle,
                      style: OutlinedButton.styleFrom(
                        shape: const StadiumBorder(),
                        backgroundColor: Colors.white,
                        foregroundColor: const Color(0xFF222222),
                        side: BorderSide(
                          color: _vehicle == null
                              ? const Color(0xFF222222)
                              : primary,
                          width: _vehicle == null ? 1 : 1.6,
                        ),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 22, vertical: 16),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              _vehicle?.nombre ?? 'Vehículos',
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w700),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Icon(Icons.menu, size: 18),
                        ],
                      ),
                    ),
                  ),

                  if (sim != null) ...[
                    const SizedBox(height: 32),

                    // Paso 2: cómo cubrir el monto
                    const _StepTitle(
                        number: 2, text: '¿Cómo querés cubrir el monto?'),
                    const SizedBox(height: 14),
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<bool>(
                        showSelectedIcon: false,
                        style: SegmentedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF333333),
                          selectedBackgroundColor: primary,
                          selectedForegroundColor: Colors.white,
                          side: BorderSide(color: Colors.grey.shade300),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          textStyle: const TextStyle(
                              fontSize: 14, fontWeight: FontWeight.w700),
                        ),
                        segments: const [
                          ButtonSegment(
                              value: true, label: Text('Financio todo')),
                          ButtonSegment(
                              value: false, label: Text('Integro capital')),
                        ],
                        selected: {_financiaTodo},
                        onSelectionChanged: (s) =>
                            setState(() => _financiaTodo = s.first),
                      ),
                    ),
                    if (!_financiaTodo) ...[
                      const SizedBox(height: 14),
                      TextField(
                        controller: _aporteController,
                        keyboardType: TextInputType.number,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          LengthLimitingTextInputFormatter(10),
                        ],
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          labelText: 'Capital a integrar',
                          prefixText: r'$ ',
                          errorText: aporteErrorText,
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Resumen
                    Card(
                      elevation: 0,
                      color: Colors.white,
                      surfaceTintColor: Colors.transparent,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                        side: BorderSide(color: Colors.grey.shade200),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
                        child: Column(
                          children: [
                            _row('Valor del vehículo',
                                _money.format(sim.vehicle.precio)),
                            _row('$pct% del vehículo',
                                _money.format(sim.base13)),
                            if (_aporte > 0)
                              _row('Capital a integrar',
                                  '- ${_money.format(_aporte)}'),
                            Divider(height: 26, color: Colors.grey.shade300),
                            _row(
                              'Monto a financiar',
                              _money.format(sim.montoFinanciar),
                              big: true,
                              valueColor: primary,
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 22),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        onPressed: _canContinue ? _continue : null,
                        style: FilledButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: const Text('Continuar',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _StepTitle extends StatelessWidget {
  final int number;
  final String text;
  const _StepTitle({required this.number, required this.text});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;
    return Row(
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: primary,
          child: Text(
            '$number',
            style: const TextStyle(
                color: Colors.white, fontSize: 13, fontWeight: FontWeight.w800),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
          ),
        ),
      ],
    );
  }
}

class _VehicleSheet extends StatelessWidget {
  final Vehicle? selected;
  final NumberFormat money;
  const _VehicleSheet({required this.selected, required this.money});

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.75,
      child: Column(
        children: [
          const SizedBox(height: 18),
          const Text('Elegí tu vehículo',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Expanded(
            child: ListView.builder(
              itemCount: vehicles.length,
              itemBuilder: (context, i) {
                final v = vehicles[i];
                final isNewModel = i == 0 || vehicles[i - 1].modelo != v.modelo;
                final tile = ListTile(
                  title: Text(v.nombre,
                      style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(money.format(v.precio)),
                  trailing: v == selected
                      ? Icon(Icons.check_circle, color: primary)
                      : null,
                  onTap: () => Navigator.of(context).pop(v),
                );
                if (!isNewModel) return tile;
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
                      child: Text(
                        v.modelo,
                        style: TextStyle(
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1,
                          color: primary,
                        ),
                      ),
                    ),
                    tile,
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
