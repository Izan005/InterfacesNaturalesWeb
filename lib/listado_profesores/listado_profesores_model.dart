import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listado_profesores_widget.dart' show ListadoProfesoresWidget;
import 'package:flutter/material.dart';

class ListadoProfesoresModel extends FlutterFlowModel<ListadoProfesoresWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaProfesores = [];
  void addToListaProfesores(dynamic item) => listaProfesores.add(item);
  void removeFromListaProfesores(dynamic item) => listaProfesores.remove(item);
  void removeAtIndexFromListaProfesores(int index) =>
      listaProfesores.removeAt(index);
  void insertAtIndexInListaProfesores(int index, dynamic item) =>
      listaProfesores.insert(index, item);
  void updateListaProfesoresAtIndex(int index, Function(dynamic) updateFn) =>
      listaProfesores[index] = updateFn(listaProfesores[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarProfesoresAction] action in ListadoProfesores widget.
  List<dynamic>? profesoresDb;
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
