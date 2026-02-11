import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listado_admins_widget.dart' show ListadoAdminsWidget;
import 'package:flutter/material.dart';

class ListadoAdminsModel extends FlutterFlowModel<ListadoAdminsWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaAdmins = [];
  void addToListaAdmins(dynamic item) => listaAdmins.add(item);
  void removeFromListaAdmins(dynamic item) => listaAdmins.remove(item);
  void removeAtIndexFromListaAdmins(int index) => listaAdmins.removeAt(index);
  void insertAtIndexInListaAdmins(int index, dynamic item) =>
      listaAdmins.insert(index, item);
  void updateListaAdminsAtIndex(int index, Function(dynamic) updateFn) =>
      listaAdmins[index] = updateFn(listaAdmins[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarAdminsAction] action in ListadoAdmins widget.
  List<dynamic>? adminsDb;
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
