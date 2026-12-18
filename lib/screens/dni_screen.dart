import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../models/vehicle.dart';
import 'loading_screen.dart';

class DniScreen extends StatefulWidget {
  final CreditSimulation simulation;
  const DniScreen({super.key, required this.simulation});

  @override
  State<DniScreen> createState() => _DniScreenState();
}

class _DniScreenState extends State<DniScreen> {
  final _formKey = GlobalKey<FormState>();
  final _dniController = TextEditingController();
  bool _consent = false;
  bool _showConsentError = false;

  @override
  void dispose() {
    _dniController.dispose();
    super.dispose();
  }

  String? _validateDni(String? value) {
    final v = value?.trim() ?? '';
    if (v.isEmpty) return 'Ingresá tu DNI';
    if (v.length < 7 || v.length > 8) return 'El DNI debe tener 7 u 8 números';
    return null;
  }

  void _submit() {
    final valid = _formKey.currentState!.validate();
    setState(() => _showConsentError = !_consent);
    if (!valid || !_consent) return;

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LoadingScreen(
          dni: _dniController.text.trim(),
          simulation: widget.simulation,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final primary = Theme.of(context).colorScheme.primary;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Card(
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(Icons.account_balance_wallet_rounded,
                            size: 40, color: primary),
                        const SizedBox(height: 16),
                        const Text(
                          'Consultá tu crédito',
                          style: TextStyle(
                              fontSize: 26, fontWeight: FontWeight.w800),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Ingresá tu DNI y mirá las opciones disponibles.',
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _dniController,
                          keyboardType: TextInputType.number,
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(8),
                          ],
                          validator: _validateDni,
                          decoration: InputDecoration(
                            labelText: 'DNI (sin puntos)',
                            prefixIcon: const Icon(Icons.badge_outlined),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        CheckboxListTile(
                          value: _consent,
                          onChanged: (v) => setState(() {
                            _consent = v ?? false;
                            _showConsentError = false;
                          }),
                          contentPadding: EdgeInsets.zero,
                          controlAffinity: ListTileControlAffinity.leading,
                          title: const Text(
                            'Acepto que se guarde mi DNI para evaluar mi consulta.',
                            style: TextStyle(fontSize: 13),
                          ),
                        ),
                        if (_showConsentError)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Text(
                              'Necesitamos tu consentimiento para continuar.',
                              style: TextStyle(
                                  color: Theme.of(context).colorScheme.error,
                                  fontSize: 12),
                            ),
                          ),
                        const SizedBox(height: 8),
                        SizedBox(
                          width: double.infinity,
                          child: FilledButton(
                            onPressed: _submit,
                            style: FilledButton.styleFrom(
                              padding: const EdgeInsets.symmetric(vertical: 16),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: const Text('Continuar',
                                style: TextStyle(fontSize: 16)),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
