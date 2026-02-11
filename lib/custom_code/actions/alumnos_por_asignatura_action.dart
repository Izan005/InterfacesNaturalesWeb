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

import '/custom_code/actions/index.dart';
import '/flutter_flow/custom_functions.dart';

Future<List<String>> alumnosPorAsignaturaAction(int idAsignatura) async {
  final supabase = Supabase.instance.client;

  final relacion = await supabase
      .from('UsuarioAsignatura')
      .select('usuario_id')
      .eq('asignatura_id', idAsignatura);

  if (relacion.isEmpty) return [];

  List<int> idsAlumnos = [];
  for (var r in relacion) {
    idsAlumnos.add(r['usuario_id'] as int);
  }

  String filtroIn = "(${idsAlumnos.join(',')})";
  final usuariosData = await supabase
      .from('Usuario')
      .select('nombre')
      .filter('id', 'in', filtroIn);

  List<String> nombresAlumnos = [];
  for (var u in usuariosData) {
    if (u['nombre'] != null) {
      nombresAlumnos.add(u['nombre'].toString());
    }
  }

  return nombresAlumnos;
}
