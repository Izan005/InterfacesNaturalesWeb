import '/flutter_flow/flutter_flow_util.dart';
import 'departamento_component_widget.dart' show DepartamentoComponentWidget;
import 'package:flutter/material.dart';

class DepartamentoComponentModel
    extends FlutterFlowModel<DepartamentoComponentWidget> {
  ///  Local state fields for this component.

  List<dynamic> listaProfesores = [];
  void addToListaProfesores(dynamic item) => listaProfesores.add(item);
  void removeFromListaProfesores(dynamic item) => listaProfesores.remove(item);
  void removeAtIndexFromListaProfesores(int index) =>
      listaProfesores.removeAt(index);
  void insertAtIndexInListaProfesores(int index, dynamic item) =>
      listaProfesores.insert(index, item);
  void updateListaProfesoresAtIndex(int index, Function(dynamic) updateFn) =>
      listaProfesores[index] = updateFn(listaProfesores[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - mostrarProfesoresPorDepartamentoAction] action in DepartamentoComponent widget.
  List<dynamic>? profesoresDb;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
