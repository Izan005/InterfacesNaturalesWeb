import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'listado_asignaturas_por_anio_widget.dart'
    show ListadoAsignaturasPorAnioWidget;
import 'package:flutter/material.dart';

class ListadoAsignaturasPorAnioModel
    extends FlutterFlowModel<ListadoAsignaturasPorAnioWidget> {
  ///  Local state fields for this page.

  List<dynamic> anio1 = [];
  void addToAnio1(dynamic item) => anio1.add(item);
  void removeFromAnio1(dynamic item) => anio1.remove(item);
  void removeAtIndexFromAnio1(int index) => anio1.removeAt(index);
  void insertAtIndexInAnio1(int index, dynamic item) =>
      anio1.insert(index, item);
  void updateAnio1AtIndex(int index, Function(dynamic) updateFn) =>
      anio1[index] = updateFn(anio1[index]);

  List<dynamic> anio2 = [];
  void addToAnio2(dynamic item) => anio2.add(item);
  void removeFromAnio2(dynamic item) => anio2.remove(item);
  void removeAtIndexFromAnio2(int index) => anio2.removeAt(index);
  void insertAtIndexInAnio2(int index, dynamic item) =>
      anio2.insert(index, item);
  void updateAnio2AtIndex(int index, Function(dynamic) updateFn) =>
      anio2[index] = updateFn(anio2[index]);

  List<dynamic> anio3 = [];
  void addToAnio3(dynamic item) => anio3.add(item);
  void removeFromAnio3(dynamic item) => anio3.remove(item);
  void removeAtIndexFromAnio3(int index) => anio3.removeAt(index);
  void insertAtIndexInAnio3(int index, dynamic item) =>
      anio3.insert(index, item);
  void updateAnio3AtIndex(int index, Function(dynamic) updateFn) =>
      anio3[index] = updateFn(anio3[index]);

  List<dynamic> anio4 = [];
  void addToAnio4(dynamic item) => anio4.add(item);
  void removeFromAnio4(dynamic item) => anio4.remove(item);
  void removeAtIndexFromAnio4(int index) => anio4.removeAt(index);
  void insertAtIndexInAnio4(int index, dynamic item) =>
      anio4.insert(index, item);
  void updateAnio4AtIndex(int index, Function(dynamic) updateFn) =>
      anio4[index] = updateFn(anio4[index]);

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - asignaturasPorAnioAction] action in ListadoAsignaturasPorAnio widget.
  List<dynamic>? anio1Db;
  // Stores action output result for [Custom Action - asignaturasPorAnioAction] action in ListadoAsignaturasPorAnio widget.
  List<dynamic>? anio2Db;
  // Stores action output result for [Custom Action - asignaturasPorAnioAction] action in ListadoAsignaturasPorAnio widget.
  List<dynamic>? anio3Db;
  // Stores action output result for [Custom Action - asignaturasPorAnioAction] action in ListadoAsignaturasPorAnio widget.
  List<dynamic>? anio4Db;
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
