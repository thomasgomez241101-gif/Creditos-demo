import 'package:flutter/material.dart';

import '../models/vehicle.dart';
import '../services/dni_repository.dart';
import 'options_screen.dart';

class LoadingScreen extends StatefulWidget {
  final String dni;
  final CreditSimulation simulation;
  const LoadingScreen({
    super.key,
    required this.dni,
    required this.simulation,
  });

  @override
  State<LoadingScreen> createState() => _LoadingScreenState();
}

class _LoadingScreenState extends State<LoadingScreen> {
  @override
  void initState() {
    super.initState();
    _run();
  }

  Future<void> _run() async {
    try {
      // Guarda el DNI y espera como mínimo 3 segundos para mostrar la carga.
      await Future.wait([
        DniRepository().save(widget.dni, widget.simulation),
        Future.delayed(const Duration(seconds: 3)),
      ]);
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => OptionsScreen(dni: widget.dni, simulation: widget.simulation)),
      );
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('No pudimos guardar tus datos. Probá de nuevo.'),
        ),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const SizedBox(
                width: 64,
                height: 64,
                child: CircularProgressIndicator(strokeWidth: 5),
              ),
              const SizedBox(height: 28),
              const Text(
                'Estamos buscando tus opciones…',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 8),
              Text(
                'Esto toma unos segundos',
                style: TextStyle(color: Colors.grey.shade600),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
