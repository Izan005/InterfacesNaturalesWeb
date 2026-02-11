import '/backend/schema/structs/index.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_charts.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import '/flutter_flow/upload_data.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'grafica_asignatura_model.dart';
export 'grafica_asignatura_model.dart';

/// Haz una página que contenga el nombre de una asignatura y una gráfica
class GraficaAsignaturaWidget extends StatefulWidget {
  const GraficaAsignaturaWidget({
    super.key,
    required this.asignatura,
  });

  final dynamic asignatura;

  static String routeName = 'GraficaAsignatura';
  static String routePath = '/graficaAsignatura';

  @override
  State<GraficaAsignaturaWidget> createState() =>
      _GraficaAsignaturaWidgetState();
}

class _GraficaAsignaturaWidgetState extends State<GraficaAsignaturaWidget> {
  late GraficaAsignaturaModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => GraficaAsignaturaModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.alumnosAsignaturaDb = await actions.alumnosPorAsignaturaAction(
        getJsonField(
          widget.asignatura,
          r'''$.id''',
        ),
      );
      _model.listaAlumnos = _model.alumnosAsignaturaDb!.toList().cast<String>();
      safeSetState(() {});
      _model.notasDb = await actions.notasPorAsignaturaAction(
        getJsonField(
          widget.asignatura,
          r'''$.id''',
        ),
        _model.listaAlumnos.length,
      );
      _model.listaNotas = _model.notasDb!.toList().cast<int>();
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
        backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
        appBar: AppBar(
          backgroundColor: FlutterFlowTheme.of(context).secondaryBackground,
          automaticallyImplyLeading: false,
          leading: FlutterFlowIconButton(
            borderColor: Colors.transparent,
            borderRadius: 20.0,
            borderWidth: 1.0,
            buttonSize: 40.0,
            icon: Icon(
              Icons.arrow_back_rounded,
              color: FlutterFlowTheme.of(context).primaryText,
              size: 24.0,
            ),
            onPressed: () async {
              context.safePop();
            },
          ),
          actions: [],
          centerTitle: false,
          elevation: 0.0,
        ),
        body: SafeArea(
          top: true,
          child: Padding(
            padding: EdgeInsets.all(20.0),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.max,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    getJsonField(
                      widget.asignatura,
                      r'''$.nombre''',
                    ).toString(),
                    style: FlutterFlowTheme.of(context).displayMedium.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FontWeight.bold,
                            fontStyle: FlutterFlowTheme.of(context)
                                .displayMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).primaryText,
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.bold,
                          fontStyle: FlutterFlowTheme.of(context)
                              .displayMedium
                              .fontStyle,
                        ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Container(
                      width: double.infinity,
                      height: 300.0,
                      decoration: BoxDecoration(
                        color: FlutterFlowTheme.of(context).primaryBackground,
                        boxShadow: [
                          BoxShadow(
                            blurRadius: 8.0,
                            color: Color(0x1A000000),
                            offset: Offset(
                              0.0,
                              2.0,
                            ),
                          )
                        ],
                        borderRadius: BorderRadius.circular(16.0),
                      ),
                      child: Container(
                        width: double.infinity,
                        height: 400.0,
                        child: FlutterFlowBarChart(
                          barData: [
                            FFBarChartData(
                              yData: _model.listaNotas,
                              color: FlutterFlowTheme.of(context).primary,
                            )
                          ],
                          xLabels: _model.listaAlumnos,
                          barWidth: 25.0,
                          barBorderRadius: BorderRadius.circular(8.0),
                          groupSpace: 5.0,
                          alignment: BarChartAlignment.spaceEvenly,
                          chartStylingInfo: ChartStylingInfo(
                            enableTooltip: true,
                            tooltipBackgroundColor:
                                FlutterFlowTheme.of(context).primaryBackground,
                            backgroundColor:
                                FlutterFlowTheme.of(context).primaryBackground,
                            showGrid: true,
                            showBorder: false,
                          ),
                          axisBounds: AxisBounds(
                            minY: 0.0,
                            maxY: 10.0,
                          ),
                          xAxisLabelInfo: AxisLabelInfo(
                            title: 'Alumno',
                            titleTextStyle: TextStyle(
                              fontSize: 14.0,
                            ),
                            showLabels: true,
                            labelInterval: 10.0,
                            reservedSize: 28.0,
                          ),
                          yAxisLabelInfo: AxisLabelInfo(
                            title: 'Nota',
                            titleTextStyle: TextStyle(
                              fontSize: 14.0,
                            ),
                            showLabels: true,
                            labelInterval: 1.0,
                            reservedSize: 42.0,
                          ),
                        ),
                      ),
                    ),
                  ),
                  FFButtonWidget(
                    onPressed: () async {
                      _model.alumnosDb =
                          await actions.usuariosPorAsignaturaAction(
                        getJsonField(
                          widget.asignatura,
                          r'''$.id''',
                        ),
                      );
                      _model.alumnosPdf = _model.alumnosDb!
                          .map((e) => UsuarioStruct.maybeFromMap(e))
                          .withoutNulls
                          .toList()
                          .cast<UsuarioStruct>();
                      safeSetState(() {});
                      _model.pdf = await actions.generarPdfAction(
                        _model.alumnosPdf.toList(),
                      );
                      {
                        safeSetState(
                            () => _model.isDataUploading_uploadDataOfw = true);
                        var selectedUploadedFiles = <FFUploadedFile>[];
                        var selectedFiles = <SelectedFile>[];
                        var downloadUrls = <String>[];
                        try {
                          selectedUploadedFiles = _model.pdf!.bytes!.isNotEmpty
                              ? [_model.pdf!]
                              : <FFUploadedFile>[];
                          selectedFiles = selectedFilesFromUploadedFiles(
                            selectedUploadedFiles,
                            storageFolderPath: 'pdfs/informes',
                          );
                          downloadUrls = await uploadSupabaseStorageFiles(
                            bucketName: 'pdfs',
                            selectedFiles: selectedFiles,
                          );
                        } finally {
                          _model.isDataUploading_uploadDataOfw = false;
                        }
                        if (selectedUploadedFiles.length ==
                                selectedFiles.length &&
                            downloadUrls.length == selectedFiles.length) {
                          safeSetState(() {
                            _model.uploadedLocalFile_uploadDataOfw =
                                selectedUploadedFiles.first;
                            _model.uploadedFileUrl_uploadDataOfw =
                                downloadUrls.first;
                          });
                        } else {
                          safeSetState(() {});
                          return;
                        }
                      }

                      safeSetState(() {});
                    },
                    text: 'Generar PDF',
                    icon: Icon(
                      Icons.picture_as_pdf,
                      size: 15.0,
                    ),
                    options: FFButtonOptions(
                      width: 130.0,
                      height: 44.0,
                      padding: EdgeInsets.all(8.0),
                      iconPadding:
                          EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 0.0),
                      iconColor: FlutterFlowTheme.of(context).info,
                      color: FlutterFlowTheme.of(context).secondary,
                      textStyle:
                          FlutterFlowTheme.of(context).bodyMedium.override(
                                font: GoogleFonts.inter(
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                                color: FlutterFlowTheme.of(context).info,
                                letterSpacing: 0.0,
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                      elevation: 0.0,
                      borderSide: BorderSide(
                        color: Colors.transparent,
                        width: 1.0,
                      ),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                  ),
                ].divide(SizedBox(height: 24.0)),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
