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

Future<List<dynamic>> usuariosPorAsignaturaAction(int idAsignatura) async {
  final supabase = Supabase.instance.client;

  try {
    // 1. Consultamos la tabla intermedia UsuarioAsignatura
    // Filtramos por la asignatura y pedimos todos los campos de la tabla Usuario relacionada
    final respuesta = await supabase
        .from('UsuarioAsignatura')
        .select('Usuario(*)')
        .eq('asignatura_id', idAsignatura);

    if (respuesta == null || respuesta.isEmpty) {
      return [];
    }

    // 2. Limpiamos la respuesta
    // La respuesta viene como: [{"Usuario": {...}}, {"Usuario": {...}}]
    // Queremos que sea una lista limpia: [{id: 1, nombre: '...'}, {...}]
    List<dynamic> usuarios = [];
    for (var fila in respuesta) {
      if (fila['Usuario'] != null) {
        usuarios.add(fila['Usuario']);
      }
    }

    return usuarios;
  } catch (e) {
    print('Error al obtener usuarios: $e');
    return [];
  }
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
