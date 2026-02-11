import '/components/departamento_component_widget.dart';
import '/components/menu_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'listado_departamentos_model.dart';
export 'listado_departamentos_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class ListadoDepartamentosWidget extends StatefulWidget {
  const ListadoDepartamentosWidget({super.key});

  static String routeName = 'ListadoDepartamentos';
  static String routePath = '/listadoDepartamentos';

  @override
  State<ListadoDepartamentosWidget> createState() =>
      _ListadoDepartamentosWidgetState();
}

class _ListadoDepartamentosWidgetState
    extends State<ListadoDepartamentosWidget> {
  late ListadoDepartamentosModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListadoDepartamentosModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.departamentosDb = await actions.mostrarDepartamentosAction();
      _model.listaDepartamentos =
          _model.departamentosDb!.toList().cast<dynamic>();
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
                      final gridviewDepart = _model.listaDepartamentos.toList();

                      return GridView.builder(
                        padding: EdgeInsets.zero,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 4,
                          crossAxisSpacing: 10.0,
                          mainAxisSpacing: 10.0,
                          childAspectRatio: 1.0,
                        ),
                        scrollDirection: Axis.vertical,
                        itemCount: gridviewDepart.length,
                        itemBuilder: (context, gridviewDepartIndex) {
                          final gridviewDepartItem =
                              gridviewDepart[gridviewDepartIndex];
                          return DepartamentoComponentWidget(
                            key: Key(
                                'Key72y_${gridviewDepartIndex}_of_${gridviewDepart.length}'),
                            departamento: gridviewDepartItem,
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
