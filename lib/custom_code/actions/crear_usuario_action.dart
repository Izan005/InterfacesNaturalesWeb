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

Future crearUsuarioAction(String nombre, String pass, String anio, String rol,
    String apellidos) async {
  final supabase = Supabase.instance.client;

  await supabase.from('Usuario').insert({
    'nombre': nombre,
    'apellidos': apellidos,
    'fecha_nacimiento': anio,
    'rol': rol,
    'pass': pass
  });
}
