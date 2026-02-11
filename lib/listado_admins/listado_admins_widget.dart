import '/components/menu_component_widget.dart';
import '/components/usuario_component_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart' as actions;
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'listado_admins_model.dart';
export 'listado_admins_model.dart';

/// Haz una pagina para listar alumnos con sus asignaturas
class ListadoAdminsWidget extends StatefulWidget {
  const ListadoAdminsWidget({super.key});

  static String routeName = 'ListadoAdmins';
  static String routePath = '/listadoAdmins';

  @override
  State<ListadoAdminsWidget> createState() => _ListadoAdminsWidgetState();
}

class _ListadoAdminsWidgetState extends State<ListadoAdminsWidget> {
  late ListadoAdminsModel _model;

  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ListadoAdminsModel());

    // On page load action.
    SchedulerBinding.instance.addPostFrameCallback((_) async {
      _model.adminsDb = await actions.mostrarAdminsAction();
      _model.listaAdmins = _model.adminsDb!.toList().cast<dynamic>();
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
                          final adminsListview = _model.listaAdmins.toList();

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
                            itemCount: adminsListview.length,
                            itemBuilder: (context, adminsListviewIndex) {
                              final adminsListviewItem =
                                  adminsListview[adminsListviewIndex];
                              return UsuarioComponentWidget(
                                key: Key(
                                    'Keydaf_${adminsListviewIndex}_of_${adminsListview.length}'),
                                usuario: adminsListviewItem,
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
