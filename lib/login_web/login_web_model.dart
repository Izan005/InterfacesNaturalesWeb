import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_web_widget.dart' show LoginWebWidget;
import 'package:flutter/material.dart';

class LoginWebModel extends FlutterFlowModel<LoginWebWidget> {
  ///  Local state fields for this page.

  dynamic adminRegistrado;

  String rol = 'no';

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  late bool passwordVisibility;
  String? Function(BuildContext, String?)? textController2Validator;
  // Stores action output result for [Custom Action - loginAdminAction] action in Button widget.
  dynamic adminDb;

  @override
  void initState(BuildContext context) {
    passwordVisibility = false;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
