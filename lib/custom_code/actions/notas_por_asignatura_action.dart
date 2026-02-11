// Automatic FlutterFlow imports
import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

Future<List<int>> notasPorAsignaturaAction(
    int idAsignatura, int alumnosCantidad) async {
  final supabase = Supabase.instance.client;

  final matriculas = await supabase
      .from('UsuarioAsignatura')
      .select('id')
      .eq('asignatura_id', idAsignatura);

  if (matriculas.isEmpty) return [];

  List<int> idsMatriculas = [];
  for (var m in matriculas) {
    if (m['id'] != null) {
      idsMatriculas.add(m['id'] as int);
    }
  }

  String filtro = "(${idsMatriculas.join(',')})";

  final notasData = await supabase
      .from('Nota')
      .select('nota')
      .filter('matricula_id', 'in', filtro);

  List<int> notas = [];

  // 5. Llenamos la lista final
  for (var n in notasData) {
    if (n['nota'] != null) {
      notas.add(n['nota'] as int);
    } else {
      notas.add(0);
    }
  }

  int dif = alumnosCantidad - notas.length;

  for (int i = 0; i < dif; i++) {
    notas.add(0);
  }

  return notas;
}
