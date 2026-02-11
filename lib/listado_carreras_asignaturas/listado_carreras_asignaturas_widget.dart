import '/components/carrera_component_widget.dart';
import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'listado_carreras_asignaturas_model.dart';
export 'listado_carreras_asignaturas_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class ListadoCarrerasAsignaturasWidget extends StatefulWidget {
  const ListadoCarrerasAsignaturasWidget({super.key});

  static String routeName = 'ListadoCarrerasAsignaturas';
  static String routePath = '/listadoCarrerasAsignaturas';

  @override
  State<ListadoCarrerasAsignaturasWidget> createState() =>
      _ListadoCarrerasAsignaturasWidgetState();
}

class _ListadoCarrerasAsignaturasWidgetState
    extends State<ListadoCarrerasAsignaturasWidget> {
  late ListadoCarrerasAsignaturasModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListadoCarrerasAsignaturasModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.carrerasDb = await actions.mostrarCarrerasAction();
      _model.listaCarreras = _model.carrerasDb!.toList().cast<dynamic>();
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
                    Expanded(
                      child: Padding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                            12.0, 0.0, 12.0, 12.0),
                        child: Builder(
                          builder: (context) {
                            final carrerasListview =
                                _model.listaCarreras.toList();

                            return GridView.builder(
                              padding: EdgeInsets.fromLTRB(
                                0,
                                20.0,
                                0,
                                0,
                              ),
                              gridDelegate:
                                  SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                crossAxisSpacing: 10.0,
                                mainAxisSpacing: 10.0,
                                childAspectRatio: 1.0,
                              ),
                              scrollDirection: Axis.vertical,
                              itemCount: carrerasListview.length,
                              itemBuilder: (context, carrerasListviewIndex) {
                                final carrerasListviewItem =
                                    carrerasListview[carrerasListviewIndex];
                                return CarreraComponentWidget(
                                  key: Key(
                                      'Keyz2h_${carrerasListviewIndex}_of_${carrerasListview.length}'),
                                  carrera: carrerasListviewItem,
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
            ],
          ),
        ),
      ),
    );
  }
}
