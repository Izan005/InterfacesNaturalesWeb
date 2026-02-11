import '/components/alumno_drag_item_widget.dart';
import '/components/asignatura_drag_target_widget.dart';
import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'matricular_alumno_model.dart';
export 'matricular_alumno_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class MatricularAlumnoWidget extends StatefulWidget {
  const MatricularAlumnoWidget({super.key});

  static String routeName = 'MatricularAlumno';
  static String routePath = '/matricularAlumno';

  @override
  State<MatricularAlumnoWidget> createState() => _MatricularAlumnoWidgetState();
}

class _MatricularAlumnoWidgetState extends State<MatricularAlumnoWidget> {
  late MatricularAlumnoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => MatricularAlumnoModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.alumnosDb = await actions.mostrarAlumnosAction();
      _model.listaAlumnos = _model.alumnosDb!.toList().cast<dynamic>();
      safeSetState(() {});
      _model.asigDb = await actions.mostrarAsignaturasAction();
      _model.listaAsig = _model.asigDb!.toList().cast<dynamic>();
      safeSetState(() {});
    });
  }

  @override
  void dispose() {
    _model.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        key: scaffoldKey,
        backgroundColor: FlutterFlowTheme.of(context).primaryBackground,
        body: SafeArea(
          top: true,
          child: Row(
            mainAxisSize: MainAxisSize.max,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              wrapWithModel(
                model: _model.menuComponentModel,
                updateCallback: () => safeSetState(() {}),
                child: MenuComponentWidget(),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.max,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Align(
                        alignment: AlignmentDirectional(0.0, 0.0),
                        child: Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              0.0, 40.0, 0.0, 0.0),
                          child: Row(
                            mainAxisSize: MainAxisSize.max,
                            children: [
                              Flexible(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  child: Builder(
                                    builder: (context) {
                                      final listviewAlumnos =
                                          _model.listaAlumnos.toList();

                                      return ListView.separated(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: listviewAlumnos.length,
                                        separatorBuilder: (_, __) =>
                                            SizedBox(height: 10.0),
                                        itemBuilder:
                                            (context, listviewAlumnosIndex) {
                                          final listviewAlumnosItem =
                                              listviewAlumnos[
                                                  listviewAlumnosIndex];
                                          return AlumnoDragItemWidget(
                                            key: Key(
                                                'Key5oy_${listviewAlumnosIndex}_of_${listviewAlumnos.length}'),
                                            alumno: listviewAlumnosItem,
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                              Flexible(
                                child: Padding(
                                  padding: EdgeInsetsDirectional.fromSTEB(
                                      12.0, 0.0, 12.0, 0.0),
                                  child: Builder(
                                    builder: (context) {
                                      final listviewDeps =
                                          _model.listaAsig.toList();

                                      return ListView.separated(
                                        padding: EdgeInsets.zero,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.vertical,
                                        itemCount: listviewDeps.length,
                                        separatorBuilder: (_, __) =>
                                            SizedBox(height: 10.0),
                                        itemBuilder:
                                            (context, listviewDepsIndex) {
                                          final listviewDepsItem =
                                              listviewDeps[listviewDepsIndex];
                                          return AsignaturaDragTargetWidget(
                                            key: Key(
                                                'Key6vu_${listviewDepsIndex}_of_${listviewDeps.length}'),
                                            asignatura: listviewDepsItem,
                                          );
                                        },
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
