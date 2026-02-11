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

Future<List<dynamic>> asginaturasPorAlumnoAction(int idAlumno) async {
  final supabase = Supabase.instance.client;

  try {
    final List<dynamic> relaciones = await supabase
        .from('UsuarioAsignatura')
        .select('asignatura_id')
        .eq('usuario_id', idAlumno);

    if (relaciones.isEmpty) return [];

    List<dynamic> listaAsignaturasCompletas = [];

    for (var fila in relaciones) {
      final int idAsignatura = fila['asignatura_id'];

      final asignaturaInfo = await supabase
          .from('Asignatura')
          .select()
          .eq('id', idAsignatura)
          .maybeSingle();

      if (asignaturaInfo != null) {
        listaAsignaturasCompletas.add(asignaturaInfo);
      }
    }

    return listaAsignaturasCompletas;
  } catch (e) {
    print('Error en asginaturasPorAlumnoAction: $e');
    return [];
  }
}
