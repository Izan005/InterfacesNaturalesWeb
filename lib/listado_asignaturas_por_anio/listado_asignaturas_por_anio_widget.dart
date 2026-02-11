import '/components/asignatura_component_widget.dart';
import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'listado_asignaturas_por_anio_model.dart';
export 'listado_asignaturas_por_anio_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class ListadoAsignaturasPorAnioWidget extends StatefulWidget {
  const ListadoAsignaturasPorAnioWidget({super.key});

  static String routeName = 'ListadoAsignaturasPorAnio';
  static String routePath = '/listadoAsignaturasPorAnio';

  @override
  State<ListadoAsignaturasPorAnioWidget> createState() =>
      _ListadoAsignaturasPorAnioWidgetState();
}

class _ListadoAsignaturasPorAnioWidgetState
    extends State<ListadoAsignaturasPorAnioWidget> {
  late ListadoAsignaturasPorAnioModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListadoAsignaturasPorAnioModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.anio1Db = await actions.asignaturasPorAnioAction(
        1,
      );
      _model.anio2Db = await actions.asignaturasPorAnioAction(
        2,
      );
      _model.anio3Db = await actions.asignaturasPorAnioAction(
        3,
      );
      _model.anio4Db = await actions.asignaturasPorAnioAction(
        4,
      );
      _model.anio1 = _model.anio1Db!.toList().cast<dynamic>();
      _model.anio2 = _model.anio2Db!.toList().cast<dynamic>();
      _model.anio3 = _model.anio3Db!.toList().cast<dynamic>();
      _model.anio4 = _model.anio4Db!.toList().cast<dynamic>();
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
              Flexible(
                child: Padding(
                  padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 12.0, 0.0),
                  child: SingleChildScrollView(
                    child: Column(
                      mainAxisSize: MainAxisSize.max,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Align(
                          alignment: AlignmentDirectional(-1.0, -1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 0.0, 0.0),
                            child: Text(
                              'Asignaturas de Primero',
                              style: FlutterFlowTheme.of(context)
                                  .headlineLarge
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 12.0, 0.0, 12.0),
                          child: Builder(
                            builder: (context) {
                              final listviewAnio1 = _model.anio1.toList();

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: listviewAnio1.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder: (context, listviewAnio1Index) {
                                  final listviewAnio1Item =
                                      listviewAnio1[listviewAnio1Index];
                                  return AsignaturaComponentWidget(
                                    key: Key(
                                        'Key0qn_${listviewAnio1Index}_of_${listviewAnio1.length}'),
                                    asignatura: listviewAnio1Item,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, -1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 0.0, 0.0),
                            child: Text(
                              'Asignaturas de Segundo',
                              style: FlutterFlowTheme.of(context)
                                  .headlineLarge
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 12.0, 0.0, 12.0),
                          child: Builder(
                            builder: (context) {
                              final listviewAnio2 = _model.anio2.toList();

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: listviewAnio2.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder: (context, listviewAnio2Index) {
                                  final listviewAnio2Item =
                                      listviewAnio2[listviewAnio2Index];
                                  return AsignaturaComponentWidget(
                                    key: Key(
                                        'Key6i4_${listviewAnio2Index}_of_${listviewAnio2.length}'),
                                    asignatura: listviewAnio2Item,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, -1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 0.0, 0.0),
                            child: Text(
                              'Asignaturas de Tercero',
                              style: FlutterFlowTheme.of(context)
                                  .headlineLarge
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 12.0, 0.0, 12.0),
                          child: Builder(
                            builder: (context) {
                              final listviewAnio3 = _model.anio3.toList();

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: listviewAnio3.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder: (context, listviewAnio3Index) {
                                  final listviewAnio3Item =
                                      listviewAnio3[listviewAnio3Index];
                                  return AsignaturaComponentWidget(
                                    key: Key(
                                        'Keyzzr_${listviewAnio3Index}_of_${listviewAnio3.length}'),
                                    asignatura: listviewAnio3Item,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                        Align(
                          alignment: AlignmentDirectional(-1.0, -1.0),
                          child: Padding(
                            padding: EdgeInsetsDirectional.fromSTEB(
                                12.0, 20.0, 0.0, 0.0),
                            child: Text(
                              'Asignaturas de Cuarto',
                              style: FlutterFlowTheme.of(context)
                                  .headlineLarge
                                  .override(
                                    font: GoogleFonts.interTight(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .headlineLarge
                                          .fontStyle,
                                    ),
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .headlineLarge
                                        .fontStyle,
                                  ),
                            ),
                          ),
                        ),
                        Padding(
                          padding: EdgeInsetsDirectional.fromSTEB(
                              12.0, 12.0, 0.0, 12.0),
                          child: Builder(
                            builder: (context) {
                              final listviewAnio4 = _model.anio4.toList();

                              return ListView.separated(
                                padding: EdgeInsets.zero,
                                shrinkWrap: true,
                                scrollDirection: Axis.vertical,
                                itemCount: listviewAnio4.length,
                                separatorBuilder: (_, __) =>
                                    SizedBox(height: 10.0),
                                itemBuilder: (context, listviewAnio4Index) {
                                  final listviewAnio4Item =
                                      listviewAnio4[listviewAnio4Index];
                                  return AsignaturaComponentWidget(
                                    key: Key(
                                        'Key6wg_${listviewAnio4Index}_of_${listviewAnio4.length}'),
                                    asignatura: listviewAnio4Item,
                                  );
                                },
                              );
                            },
                          ),
                        ),
                      ],
                    ),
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
