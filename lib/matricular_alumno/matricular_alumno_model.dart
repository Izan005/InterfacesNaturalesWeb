import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'matricular_alumno_widget.dart' show MatricularAlumnoWidget;
import 'package:flutter/material.dart';

class MatricularAlumnoModel extends FlutterFlowModel<MatricularAlumnoWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaAlumnos = [];
  void addToListaAlumnos(dynamic item) => listaAlumnos.add(item);
  void removeFromListaAlumnos(dynamic item) => listaAlumnos.remove(item);
  void removeAtIndexFromListaAlumnos(int index) => listaAlumnos.removeAt(index);
  void insertAtIndexInListaAlumnos(int index, dynamic item) =>
      listaAlumnos.insert(index, item);
  void updateListaAlumnosAtIndex(int index, Function(dynamic) updateFn) =>
      listaAlumnos[index] = updateFn(listaAlumnos[index]);

  List<dynamic> listaAsig = [];
  void addToListaAsig(dynamic item) => listaAsig.add(item);
  void removeFromListaAsig(dynamic item) => listaAsig.remove(item);
  void removeAtIndexFromListaAsig(int index) => listaAsig.removeAt(index);
  void insertAtIndexInListaAsig(int index, dynamic item) =>
      listaAsig.insert(index, item);
  void updateListaAsigAtIndex(int index, Function(dynamic) updateFn) =>
      listaAsig[index] = updateFn(listaAsig[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarAlumnosAction] action in MatricularAlumno widget.
  List<dynamic>? alumnosDb;
  // Stores action output result for [Custom Action - mostrarAsignaturasAction] action in MatricularAlumno widget.
  List<dynamic>? asigDb;
  // Model for MenuComponent component.
  late MenuComponentModel menuComponentModel;

  @override
  void initState(BuildContext context) {
    menuComponentModel = createModel(context, () => MenuComponentModel());
  }

  @override
  void dispose() {
    menuComponentModel.dispose();
  }
}
