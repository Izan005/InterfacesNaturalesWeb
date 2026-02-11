import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'modificar_departamento_widget.dart' show ModificarDepartamentoWidget;
import 'package:flutter/material.dart';

class ModificarDepartamentoModel
    extends FlutterFlowModel<ModificarDepartamentoWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for MenuComponent component.
  late MenuComponentModel menuComponentModel;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {
    menuComponentModel = createModel(context, () => MenuComponentModel());
  }

  @override
  void dispose() {
    menuComponentModel.dispose();
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
