import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'grafica_asignatura_widget.dart' show GraficaAsignaturaWidget;
import 'package:flutter/material.dart';

class GraficaAsignaturaModel extends FlutterFlowModel<GraficaAsignaturaWidget> {
  ///  Local state fields for this page.
  /// listaNotas
  List<String> listaAlumnos = [];
  void addToListaAlumnos(String item) => listaAlumnos.add(item);
  void removeFromListaAlumnos(String item) => listaAlumnos.remove(item);
  void removeAtIndexFromListaAlumnos(int index) => listaAlumnos.removeAt(index);
  void insertAtIndexInListaAlumnos(int index, String item) =>
      listaAlumnos.insert(index, item);
  void updateListaAlumnosAtIndex(int index, Function(String) updateFn) =>
      listaAlumnos[index] = updateFn(listaAlumnos[index]);

  List<int> listaNotas = [];
  void addToListaNotas(int item) => listaNotas.add(item);
  void removeFromListaNotas(int item) => listaNotas.remove(item);
  void removeAtIndexFromListaNotas(int index) => listaNotas.removeAt(index);
  void insertAtIndexInListaNotas(int index, int item) =>
      listaNotas.insert(index, item);
  void updateListaNotasAtIndex(int index, Function(int) updateFn) =>
      listaNotas[index] = updateFn(listaNotas[index]);

  List<UsuarioStruct> alumnosPdf = [];
  void addToAlumnosPdf(UsuarioStruct item) => alumnosPdf.add(item);
  void removeFromAlumnosPdf(UsuarioStruct item) => alumnosPdf.remove(item);
  void removeAtIndexFromAlumnosPdf(int index) => alumnosPdf.removeAt(index);
  void insertAtIndexInAlumnosPdf(int index, UsuarioStruct item) =>
      alumnosPdf.insert(index, item);
  void updateAlumnosPdfAtIndex(int index, Function(UsuarioStruct) updateFn) =>
      alumnosPdf[index] = updateFn(alumnosPdf[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - alumnosPorAsignaturaAction] action in GraficaAsignatura widget.
  List<String>? alumnosAsignaturaDb;
  // Stores action output result for [Custom Action - notasPorAsignaturaAction] action in GraficaAsignatura widget.
  List<int>? notasDb;
  // Stores action output result for [Custom Action - usuariosPorAsignaturaAction] action in Button widget.
  List<dynamic>? alumnosDb;
  // Stores action output result for [Custom Action - generarPdfAction] action in Button widget.
  FFUploadedFile? pdf;
  bool isDataUploading_uploadDataOfw = false;
  FFUploadedFile uploadedLocalFile_uploadDataOfw =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataOfw = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
