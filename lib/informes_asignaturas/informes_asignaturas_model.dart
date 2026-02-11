import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'informes_asignaturas_widget.dart' show InformesAsignaturasWidget;
import 'package:flutter/material.dart';

class InformesAsignaturasModel
    extends FlutterFlowModel<InformesAsignaturasWidget> {
  ///  Local state fields for this page.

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

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarAsignaturasAction] action in InformesAsignaturas widget.
  List<dynamic>? asignaturasDb;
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
