import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listado_carreras_asignaturas_widget.dart'
    show ListadoCarrerasAsignaturasWidget;
import 'package:flutter/material.dart';

class ListadoCarrerasAsignaturasModel
    extends FlutterFlowModel<ListadoCarrerasAsignaturasWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaCarreras = [];
  void addToListaCarreras(dynamic item) => listaCarreras.add(item);
  void removeFromListaCarreras(dynamic item) => listaCarreras.remove(item);
  void removeAtIndexFromListaCarreras(int index) =>
      listaCarreras.removeAt(index);
  void insertAtIndexInListaCarreras(int index, dynamic item) =>
      listaCarreras.insert(index, item);
  void updateListaCarrerasAtIndex(int index, Function(dynamic) updateFn) =>
      listaCarreras[index] = updateFn(listaCarreras[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarCarrerasAction] action in ListadoCarrerasAsignaturas widget.
  List<dynamic>? carrerasDb;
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
