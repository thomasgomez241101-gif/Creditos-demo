import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config.dart';

class DniRepository {
  /// Guarda el DNI con su fecha y el consentimiento.
  /// Con Supabase configurado va a la tabla `dni_registros`;
  /// si no, queda en el almacenamiento local (solo para probar la demo).
  Future<void> save(String dni) async {
    final now = DateTime.now().toUtc().toIso8601String();

    if (AppConfig.supabaseConfigured) {
      await Supabase.instance.client.from('dni_registros').insert({
        'dni': dni,
        'consentimiento': true,
        'created_at': now,
      });
      return;
    }

    final prefs = await SharedPreferences.getInstance();
    final list = prefs.getStringList('dni_registros') ?? <String>[];
    list.add('$dni|$now');
    await prefs.setStringList('dni_registros', list);
  }
}
