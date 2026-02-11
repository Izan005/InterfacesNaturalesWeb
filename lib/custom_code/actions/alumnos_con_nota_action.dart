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

Future<List<dynamic>> alumnosConNotaAction() async {
  final supabase = Supabase.instance.client;

  final respuestaNotas = await supabase.from('Nota').select('matricula_id');

  if (respuestaNotas.isEmpty) return [];

  List<int> idsConNota = [];
  for (var nota in respuestaNotas) {
    idsConNota.add(nota['matricula_id'] as int);
  }

  // Filtro para el join
  String filtroIn = "(${idsConNota.join(',')})";

  final respuestaMatriculas = await supabase
      .from('UsuarioAsignatura')
      .select('Usuario(*)')
      .filter('id', 'in', filtroIn);

  if (respuestaMatriculas == null || respuestaMatriculas.isEmpty) return [];

  List<dynamic> listaUsuarios = [];
  for (var registro in respuestaMatriculas) {
    if (registro['Usuario'] != null) {
      listaUsuarios.add(registro['Usuario']);
    }
  }

  return listaUsuarios;
}
