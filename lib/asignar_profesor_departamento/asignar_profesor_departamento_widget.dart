import '/components/departamento_drag_target_widget.dart';
import '/components/menu_component_widget.dart';
import '/components/profesor_drag_item_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'asignar_profesor_departamento_model.dart';
export 'asignar_profesor_departamento_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class AsignarProfesorDepartamentoWidget extends StatefulWidget {
  const AsignarProfesorDepartamentoWidget({super.key});

  static String routeName = 'AsignarProfesorDepartamento';
  static String routePath = '/asignarProfesorDepartamento';

  @override
  State<AsignarProfesorDepartamentoWidget> createState() =>
      _AsignarProfesorDepartamentoWidgetState();
}

class _AsignarProfesorDepartamentoWidgetState
    extends State<AsignarProfesorDepartamentoWidget> {
  late AsignarProfesorDepartamentoModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AsignarProfesorDepartamentoModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.profesoresDb = await actions.mostrarProfesoresSinDepAction();
      _model.listaProfes = _model.profesoresDb!.toList().cast<dynamic>();
      safeSetState(() {});
      _model.depDb = await actions.mostrarDepartamentosAction();
      _model.listaDep = _model.depDb!.toList().cast<dynamic>();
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
                child: Column(
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    Align(
                      alignment: AlignmentDirectional(0.0, 0.0),
                      child: Padding(
                        padding:
                            EdgeInsetsDirectional.fromSTEB(0.0, 40.0, 0.0, 0.0),
                        child: Row(
                          mainAxisSize: MainAxisSize.max,
                          children: [
                            Flexible(
                              child: Padding(
                                padding: EdgeInsetsDirectional.fromSTEB(
                                    12.0, 0.0, 12.0, 0.0),
                                child: Builder(
                                  builder: (context) {
                                    final listviewProfes =
                                        _model.listaProfes.toList();

                                    return ListView.separated(
                                      padding: EdgeInsets.zero,
                                      shrinkWrap: true,
                                      scrollDirection: Axis.vertical,
                                      itemCount: listviewProfes.length,
                                      separatorBuilder: (_, __) =>
                                          SizedBox(height: 10.0),
                                      itemBuilder:
                                          (context, listviewProfesIndex) {
                                        final listviewProfesItem =
                                            listviewProfes[listviewProfesIndex];
                                        return ProfesorDragItemWidget(
                                          key: Key(
                                              'Key5e4_${listviewProfesIndex}_of_${listviewProfes.length}'),
                                          profesor: listviewProfesItem,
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
                                        _model.listaDep.toList();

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
                                        return DepartamentoDragTargetWidget(
                                          key: Key(
                                              'Key0oj_${listviewDepsIndex}_of_${listviewDeps.length}'),
                                          departamento: listviewDepsItem,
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
            ],
          ),
        ),
      ),
    );
  }
}
