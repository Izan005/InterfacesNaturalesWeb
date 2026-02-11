import '/components/informe_asignatura_component_widget.dart';
import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'informes_asignaturas_model.dart';
export 'informes_asignaturas_model.dart';

class InformesAsignaturasWidget extends StatefulWidget {
  const InformesAsignaturasWidget({super.key});

  static String routeName = 'InformesAsignaturas';
  static String routePath = '/informesAsignaturas';

  @override
  State<InformesAsignaturasWidget> createState() =>
      _InformesAsignaturasWidgetState();
}

class _InformesAsignaturasWidgetState extends State<InformesAsignaturasWidget> {
  late InformesAsignaturasModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => InformesAsignaturasModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.asignaturasDb = await actions.mostrarAsignaturasAction();
      _model.listaAsignaturas = _model.asignaturasDb!.toList().cast<dynamic>();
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
                child: Padding(
                  padding:
                      EdgeInsetsDirectional.fromSTEB(12.0, 12.0, 12.0, 12.0),
                  child: Builder(
                    builder: (context) {
                      final gridAsignaturas = _model.listaAsignaturas.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 3,
                          crossAxisSpacing: 3.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 2.0,
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: gridAsignaturas.length,
                        itemBuilder: (context, gridAsignaturasIndex) {
                          final gridAsignaturasItem =
                              gridAsignaturas[gridAsignaturasIndex];
                          return InformeAsignaturaComponentWidget(
                            key: Key(
                                'Keynbl_${gridAsignaturasIndex}_of_${gridAsignaturas.length}'),
                            asignatura: gridAsignaturasItem,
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
    );
  }
}
