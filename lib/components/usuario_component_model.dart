import '/flutter_flow/flutter_flow_util.dart';
import 'usuario_component_widget.dart' show UsuarioComponentWidget;
import 'package:flutter/material.dart';

class UsuarioComponentModel extends FlutterFlowModel<UsuarioComponentWidget> {
  ///  Local state fields for this component.

  List<dynamic> asignaturas = [];
  void addToAsignaturas(dynamic item) => asignaturas.add(item);
  void removeFromAsignaturas(dynamic item) => asignaturas.remove(item);
  void removeAtIndexFromAsignaturas(int index) => asignaturas.removeAt(index);
  void insertAtIndexInAsignaturas(int index, dynamic item) =>
      asignaturas.insert(index, item);
  void updateAsignaturasAtIndex(int index, Function(dynamic) updateFn) =>
      asignaturas[index] = updateFn(asignaturas[index]);

  ///  State fields for stateful widgets in this component.

  // Stores action output result for [Custom Action - asginaturasPorAlumnoAction] action in UsuarioComponent widget.
  List<dynamic>? asignaturasDb;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
