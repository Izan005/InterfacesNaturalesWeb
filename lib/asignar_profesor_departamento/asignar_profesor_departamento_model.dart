import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'asignar_profesor_departamento_widget.dart'
    show AsignarProfesorDepartamentoWidget;
import 'package:flutter/material.dart';

class AsignarProfesorDepartamentoModel
    extends FlutterFlowModel<AsignarProfesorDepartamentoWidget> {
  ///  Local state fields for this page.

  List<dynamic> listaProfes = [];
  void addToListaProfes(dynamic item) => listaProfes.add(item);
  void removeFromListaProfes(dynamic item) => listaProfes.remove(item);
  void removeAtIndexFromListaProfes(int index) => listaProfes.removeAt(index);
  void insertAtIndexInListaProfes(int index, dynamic item) =>
      listaProfes.insert(index, item);
  void updateListaProfesAtIndex(int index, Function(dynamic) updateFn) =>
      listaProfes[index] = updateFn(listaProfes[index]);

  List<dynamic> listaDep = [];
  void addToListaDep(dynamic item) => listaDep.add(item);
  void removeFromListaDep(dynamic item) => listaDep.remove(item);
  void removeAtIndexFromListaDep(int index) => listaDep.removeAt(index);
  void insertAtIndexInListaDep(int index, dynamic item) =>
      listaDep.insert(index, item);
  void updateListaDepAtIndex(int index, Function(dynamic) updateFn) =>
      listaDep[index] = updateFn(listaDep[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - mostrarProfesoresSinDepAction] action in AsignarProfesorDepartamento widget.
  List<dynamic>? profesoresDb;
  // Stores action output result for [Custom Action - mostrarDepartamentosAction] action in AsignarProfesorDepartamento widget.
  List<dynamic>? depDb;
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
