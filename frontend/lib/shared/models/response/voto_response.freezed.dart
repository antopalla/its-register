// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voto_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VotoResponse _$VotoResponseFromJson(Map<String, dynamic> json) {
  return _VotoResponse.fromJson(json);
}

/// @nodoc
mixin _$VotoResponse {
  int get id => throw _privateConstructorUsedError;
  double get valore => throw _privateConstructorUsedError;
  String get tipo => throw _privateConstructorUsedError;

  /// Data voto in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  int get studenteId => throw _privateConstructorUsedError;
  String get studenteNome => throw _privateConstructorUsedError;
  String get studenteCognome => throw _privateConstructorUsedError;
  int get moduloId => throw _privateConstructorUsedError;
  String get moduloNome => throw _privateConstructorUsedError;

  /// Serializes this VotoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VotoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VotoResponseCopyWith<VotoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VotoResponseCopyWith<$Res> {
  factory $VotoResponseCopyWith(
    VotoResponse value,
    $Res Function(VotoResponse) then,
  ) = _$VotoResponseCopyWithImpl<$Res, VotoResponse>;
  @useResult
  $Res call({
    int id,
    double valore,
    String tipo,
    String data,
    String? note,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int moduloId,
    String moduloNome,
  });
}

/// @nodoc
class _$VotoResponseCopyWithImpl<$Res, $Val extends VotoResponse>
    implements $VotoResponseCopyWith<$Res> {
  _$VotoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VotoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? valore = null,
    Object? tipo = null,
    Object? data = null,
    Object? note = freezed,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? moduloId = null,
    Object? moduloNome = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            valore: null == valore
                ? _value.valore
                : valore // ignore: cast_nullable_to_non_nullable
                      as double,
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as String,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as String,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            studenteNome: null == studenteNome
                ? _value.studenteNome
                : studenteNome // ignore: cast_nullable_to_non_nullable
                      as String,
            studenteCognome: null == studenteCognome
                ? _value.studenteCognome
                : studenteCognome // ignore: cast_nullable_to_non_nullable
                      as String,
            moduloId: null == moduloId
                ? _value.moduloId
                : moduloId // ignore: cast_nullable_to_non_nullable
                      as int,
            moduloNome: null == moduloNome
                ? _value.moduloNome
                : moduloNome // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VotoResponseImplCopyWith<$Res>
    implements $VotoResponseCopyWith<$Res> {
  factory _$$VotoResponseImplCopyWith(
    _$VotoResponseImpl value,
    $Res Function(_$VotoResponseImpl) then,
  ) = __$$VotoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    double valore,
    String tipo,
    String data,
    String? note,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int moduloId,
    String moduloNome,
  });
}

/// @nodoc
class __$$VotoResponseImplCopyWithImpl<$Res>
    extends _$VotoResponseCopyWithImpl<$Res, _$VotoResponseImpl>
    implements _$$VotoResponseImplCopyWith<$Res> {
  __$$VotoResponseImplCopyWithImpl(
    _$VotoResponseImpl _value,
    $Res Function(_$VotoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VotoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? valore = null,
    Object? tipo = null,
    Object? data = null,
    Object? note = freezed,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? moduloId = null,
    Object? moduloNome = null,
  }) {
    return _then(
      _$VotoResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        valore: null == valore
            ? _value.valore
            : valore // ignore: cast_nullable_to_non_nullable
                  as double,
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as String,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        studenteNome: null == studenteNome
            ? _value.studenteNome
            : studenteNome // ignore: cast_nullable_to_non_nullable
                  as String,
        studenteCognome: null == studenteCognome
            ? _value.studenteCognome
            : studenteCognome // ignore: cast_nullable_to_non_nullable
                  as String,
        moduloId: null == moduloId
            ? _value.moduloId
            : moduloId // ignore: cast_nullable_to_non_nullable
                  as int,
        moduloNome: null == moduloNome
            ? _value.moduloNome
            : moduloNome // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VotoResponseImpl implements _VotoResponse {
  const _$VotoResponseImpl({
    required this.id,
    required this.valore,
    required this.tipo,
    required this.data,
    this.note,
    required this.studenteId,
    required this.studenteNome,
    required this.studenteCognome,
    required this.moduloId,
    required this.moduloNome,
  });

  factory _$VotoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$VotoResponseImplFromJson(json);

  @override
  final int id;
  @override
  final double valore;
  @override
  final String tipo;

  /// Data voto in formato YYYY-MM-DD.
  @override
  final String data;
  @override
  final String? note;
  @override
  final int studenteId;
  @override
  final String studenteNome;
  @override
  final String studenteCognome;
  @override
  final int moduloId;
  @override
  final String moduloNome;

  @override
  String toString() {
    return 'VotoResponse(id: $id, valore: $valore, tipo: $tipo, data: $data, note: $note, studenteId: $studenteId, studenteNome: $studenteNome, studenteCognome: $studenteCognome, moduloId: $moduloId, moduloNome: $moduloNome)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VotoResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.valore, valore) || other.valore == valore) &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.studenteNome, studenteNome) ||
                other.studenteNome == studenteNome) &&
            (identical(other.studenteCognome, studenteCognome) ||
                other.studenteCognome == studenteCognome) &&
            (identical(other.moduloId, moduloId) ||
                other.moduloId == moduloId) &&
            (identical(other.moduloNome, moduloNome) ||
                other.moduloNome == moduloNome));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    valore,
    tipo,
    data,
    note,
    studenteId,
    studenteNome,
    studenteCognome,
    moduloId,
    moduloNome,
  );

  /// Create a copy of VotoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VotoResponseImplCopyWith<_$VotoResponseImpl> get copyWith =>
      __$$VotoResponseImplCopyWithImpl<_$VotoResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VotoResponseImplToJson(this);
  }
}

abstract class _VotoResponse implements VotoResponse {
  const factory _VotoResponse({
    required final int id,
    required final double valore,
    required final String tipo,
    required final String data,
    final String? note,
    required final int studenteId,
    required final String studenteNome,
    required final String studenteCognome,
    required final int moduloId,
    required final String moduloNome,
  }) = _$VotoResponseImpl;

  factory _VotoResponse.fromJson(Map<String, dynamic> json) =
      _$VotoResponseImpl.fromJson;

  @override
  int get id;
  @override
  double get valore;
  @override
  String get tipo;

  /// Data voto in formato YYYY-MM-DD.
  @override
  String get data;
  @override
  String? get note;
  @override
  int get studenteId;
  @override
  String get studenteNome;
  @override
  String get studenteCognome;
  @override
  int get moduloId;
  @override
  String get moduloNome;

  /// Create a copy of VotoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VotoResponseImplCopyWith<_$VotoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
