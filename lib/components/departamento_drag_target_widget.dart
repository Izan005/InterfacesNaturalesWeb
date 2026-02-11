import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'departamento_drag_target_model.dart';
export 'departamento_drag_target_model.dart';

class DepartamentoDragTargetWidget extends StatefulWidget {
  const DepartamentoDragTargetWidget({
    super.key,
    required this.departamento,
  });

  final dynamic departamento;

  @override
  State<DepartamentoDragTargetWidget> createState() =>
      _DepartamentoDragTargetWidgetState();
}

class _DepartamentoDragTargetWidgetState
    extends State<DepartamentoDragTargetWidget> {
  late DepartamentoDragTargetModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DepartamentoDragTargetModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DragTarget<String>(
      onAcceptWithDetails: (details) async {
        _model.color = FlutterFlowTheme.of(context).primaryBackground;
        safeSetState(() {});
        if (details.data != '') {
          await actions.asignarProfesorDepartamentoAction(
            details.data,
            getJsonField(
              widget.departamento,
              r'''$.id''',
            ),
          );
          ScaffoldMessenger.of(context).clearSnackBars();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                'Profesor añadido correctamente al departamento seleccionado.',
                style: TextStyle(
                  color: FlutterFlowTheme.of(context).primaryText,
                ),
              ),
              duration: Duration(milliseconds: 4000),
              backgroundColor: FlutterFlowTheme.of(context).secondary,
            ),
          );
        }

        safeSetState(() {});
      },
      onWillAcceptWithDetails: (details) {
        (() async {
          _model.color = FlutterFlowTheme.of(context).secondaryText;
          safeSetState(() {});

          safeSetState(() {});
        })();
        return true;
      },
      onLeave: (data) async {
        _model.color = FlutterFlowTheme.of(context).primaryBackground;
        safeSetState(() {});

        safeSetState(() {});
      },
      builder: (context, _, __) {
        return Container(
          width: 100.0,
          height: 100.0,
          decoration: BoxDecoration(
            color: _model.color,
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Align(
            alignment: AlignmentDirectional(0.0, 0.0),
            child: Text(
              getJsonField(
                widget.departamento,
                r'''$.nombre''',
              ).toString(),
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    font: GoogleFonts.inter(
                      fontWeight: FontWeight.bold,
                      fontStyle:
                          FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                    ),
                    fontSize: 18.0,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.bold,
                    fontStyle:
                        FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                  ),
            ),
          ),
        );
      },
    );
  }
}
