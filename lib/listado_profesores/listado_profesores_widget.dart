import '/components/menu_component_widget.dart';
import '/components/usuario_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'listado_profesores_model.dart';
export 'listado_profesores_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class ListadoProfesoresWidget extends StatefulWidget {
  const ListadoProfesoresWidget({super.key});

  static String routeName = 'ListadoProfesores';
  static String routePath = '/listadoProfesores';

  @override
  State<ListadoProfesoresWidget> createState() =>
      _ListadoProfesoresWidgetState();
}

class _ListadoProfesoresWidgetState extends State<ListadoProfesoresWidget> {
  late ListadoProfesoresModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListadoProfesoresModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.profesoresDb = await actions.mostrarProfesoresAction();
      _model.listaProfesores = _model.profesoresDb!.toList().cast<dynamic>();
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
                      child: Builder(
                        builder: (context) {
                          final profesoresListview =
                              _model.listaProfesores.toList();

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
                            itemCount: profesoresListview.length,
                            itemBuilder: (context, profesoresListviewIndex) {
                              final profesoresListviewItem =
                                  profesoresListview[profesoresListviewIndex];
                              return UsuarioComponentWidget(
                                key: Key(
                                    'Keye8b_${profesoresListviewIndex}_of_${profesoresListview.length}'),
                                usuario: profesoresListviewItem,
                                alumno: false,
                              );
                            },
                          );
                        },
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
