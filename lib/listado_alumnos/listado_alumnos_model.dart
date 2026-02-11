import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listado_alumnos_widget.dart' show ListadoAlumnosWidget;
import 'package:flutter/material.dart';

class ListadoAlumnosModel extends FlutterFlowModel<ListadoAlumnosWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaAlumnos = [];
  void addToListaAlumnos(dynamic item) => listaAlumnos.add(item);
  void removeFromListaAlumnos(dynamic item) => listaAlumnos.remove(item);
  void removeAtIndexFromListaAlumnos(int index) => listaAlumnos.removeAt(index);
  void insertAtIndexInListaAlumnos(int index, dynamic item) =>
      listaAlumnos.insert(index, item);
  void updateListaAlumnosAtIndex(int index, Function(dynamic) updateFn) =>
      listaAlumnos[index] = updateFn(listaAlumnos[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarAlumnosAction] action in ListadoAlumnos widget.
  List<dynamic>? alumnosDb;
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
