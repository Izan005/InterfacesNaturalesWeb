// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UsuarioStruct extends BaseStruct {
  UsuarioStruct({
    int? id,
    String? nombre,
    String? apellidos,
    String? fechaNacimiento,
    String? rol,
    String? pass,
    int? departamentoId,
  })  : _id = id,
        _nombre = nombre,
        _apellidos = apellidos,
        _fechaNacimiento = fechaNacimiento,
        _rol = rol,
        _pass = pass,
        _departamentoId = departamentoId;

  // "id" field.
  int? _id;
  int get id => _id ?? 0;
  set id(int? val) => _id = val;

  void incrementId(int amount) => id = id + amount;

  bool hasId() => _id != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  set nombre(String? val) => _nombre = val;

  bool hasNombre() => _nombre != null;

  // "apellidos" field.
  String? _apellidos;
  String get apellidos => _apellidos ?? '';
  set apellidos(String? val) => _apellidos = val;

  bool hasApellidos() => _apellidos != null;

  // "fecha_nacimiento" field.
  String? _fechaNacimiento;
  String get fechaNacimiento => _fechaNacimiento ?? '';
  set fechaNacimiento(String? val) => _fechaNacimiento = val;

  bool hasFechaNacimiento() => _fechaNacimiento != null;

  // "rol" field.
  String? _rol;
  String get rol => _rol ?? '';
  set rol(String? val) => _rol = val;

  bool hasRol() => _rol != null;

  // "pass" field.
  String? _pass;
  String get pass => _pass ?? '';
  set pass(String? val) => _pass = val;

  bool hasPass() => _pass != null;

  // "departamento_id" field.
  int? _departamentoId;
  int get departamentoId => _departamentoId ?? 0;
  set departamentoId(int? val) => _departamentoId = val;

  void incrementDepartamentoId(int amount) =>
      departamentoId = departamentoId + amount;

  bool hasDepartamentoId() => _departamentoId != null;

  static UsuarioStruct fromMap(Map<String, dynamic> data) => UsuarioStruct(
        id: castToType<int>(data['id']),
        nombre: data['nombre'] as String?,
        apellidos: data['apellidos'] as String?,
        fechaNacimiento: data['fecha_nacimiento'] as String?,
        rol: data['rol'] as String?,
        pass: data['pass'] as String?,
        departamentoId: castToType<int>(data['departamento_id']),
      );

  static UsuarioStruct? maybeFromMap(dynamic data) =>
      data is Map ? UsuarioStruct.fromMap(data.cast<String, dynamic>()) : null;

  Map<String, dynamic> toMap() => {
        'id': _id,
        'nombre': _nombre,
        'apellidos': _apellidos,
        'fecha_nacimiento': _fechaNacimiento,
        'rol': _rol,
        'pass': _pass,
        'departamento_id': _departamentoId,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'id': serializeParam(
          _id,
          ParamType.int,
        ),
        'nombre': serializeParam(
          _nombre,
          ParamType.String,
        ),
        'apellidos': serializeParam(
          _apellidos,
          ParamType.String,
        ),
        'fecha_nacimiento': serializeParam(
          _fechaNacimiento,
          ParamType.String,
        ),
        'rol': serializeParam(
          _rol,
          ParamType.String,
        ),
        'pass': serializeParam(
          _pass,
          ParamType.String,
        ),
        'departamento_id': serializeParam(
          _departamentoId,
          ParamType.int,
        ),
      }.withoutNulls;

  static UsuarioStruct fromSerializableMap(Map<String, dynamic> data) =>
      UsuarioStruct(
        id: deserializeParam(
          data['id'],
          ParamType.int,
          false,
        ),
        nombre: deserializeParam(
          data['nombre'],
          ParamType.String,
          false,
        ),
        apellidos: deserializeParam(
          data['apellidos'],
          ParamType.String,
          false,
        ),
        fechaNacimiento: deserializeParam(
          data['fecha_nacimiento'],
          ParamType.String,
          false,
        ),
        rol: deserializeParam(
          data['rol'],
          ParamType.String,
          false,
        ),
        pass: deserializeParam(
          data['pass'],
          ParamType.String,
          false,
        ),
        departamentoId: deserializeParam(
          data['departamento_id'],
          ParamType.int,
          false,
        ),
      );

  @override
  String toString() => 'UsuarioStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is UsuarioStruct &&
        id == other.id &&
        nombre == other.nombre &&
        apellidos == other.apellidos &&
        fechaNacimiento == other.fechaNacimiento &&
        rol == other.rol &&
        pass == other.pass &&
        departamentoId == other.departamentoId;
  }

  @override
  int get hashCode => const ListEquality().hash(
      [id, nombre, apellidos, fechaNacimiento, rol, pass, departamentoId]);
}

UsuarioStruct createUsuarioStruct({
  int? id,
  String? nombre,
  String? apellidos,
  String? fechaNacimiento,
  String? rol,
  String? pass,
  int? departamentoId,
}) =>
    UsuarioStruct(
      id: id,
      nombre: nombre,
      apellidos: apellidos,
      fechaNacimiento: fechaNacimiento,
      rol: rol,
      pass: pass,
      departamentoId: departamentoId,
    );
