import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listado_departamentos_widget.dart' show ListadoDepartamentosWidget;
import 'package:flutter/material.dart';

class ListadoDepartamentosModel
    extends FlutterFlowModel<ListadoDepartamentosWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaDepartamentos = [];
  void addToListaDepartamentos(dynamic item) => listaDepartamentos.add(item);
  void removeFromListaDepartamentos(dynamic item) =>
      listaDepartamentos.remove(item);
  void removeAtIndexFromListaDepartamentos(int index) =>
      listaDepartamentos.removeAt(index);
  void insertAtIndexInListaDepartamentos(int index, dynamic item) =>
      listaDepartamentos.insert(index, item);
  void updateListaDepartamentosAtIndex(int index, Function(dynamic) updateFn) =>
      listaDepartamentos[index] = updateFn(listaDepartamentos[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarDepartamentosAction] action in ListadoDepartamentos widget.
  List<dynamic>? departamentosDb;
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
