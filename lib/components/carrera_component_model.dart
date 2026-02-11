import '/flutter_flow/flutter_flow_util.dart';
import 'carrera_component_widget.dart' show CarreraComponentWidget;
import 'package:flutter/material.dart';

class CarreraComponentModel extends FlutterFlowModel<CarreraComponentWidget> {
  ///  Local state fields for this component.

  List<dynamic> listaAsignaturas = [];
  void addToListaAsignaturas(dynamic item) => listaAsignaturas.add(item);
  void removeFromListaAsignaturas(dynamic item) =>
      listaAsignaturas.remove(item);
  void removeAtIndexFromListaAsignaturas(int index) =>
      listaAsignaturas.removeAt(index);
  void insertAtIndexInListaAsignaturas(int index, dynamic item) =>
      listaAsignaturas.insert(index, item);
  void updateListaAsignaturasAtIndex(int index, Function(dynamic) updateFn) =>
      listaAsignaturas[index] = updateFn(listaAsignaturas[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - mostrarAsignaturasCarreraAction] action in CarreraComponent widget.
  List<dynamic>? asignaturasCarreraDb;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
