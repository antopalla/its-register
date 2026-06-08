// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'voto_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

VotoRequest _$VotoRequestFromJson(Map<String, dynamic> json) {
  return _VotoRequest.fromJson(json);
}

/// @nodoc
mixin _$VotoRequest {
  int get studenteId => throw _privateConstructorUsedError;
  int get moduloId => throw _privateConstructorUsedError;

  /// Valore del voto in scala 0.0-10.0.
  double get valore => throw _privateConstructorUsedError;
  TipoVoto get tipo => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this VotoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of VotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $VotoRequestCopyWith<VotoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $VotoRequestCopyWith<$Res> {
  factory $VotoRequestCopyWith(
    VotoRequest value,
    $Res Function(VotoRequest) then,
  ) = _$VotoRequestCopyWithImpl<$Res, VotoRequest>;
  @useResult
  $Res call({
    int studenteId,
    int moduloId,
    double valore,
    TipoVoto tipo,
    String? note,
  });
}

/// @nodoc
class _$VotoRequestCopyWithImpl<$Res, $Val extends VotoRequest>
    implements $VotoRequestCopyWith<$Res> {
  _$VotoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of VotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? moduloId = null,
    Object? valore = null,
    Object? tipo = null,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            moduloId: null == moduloId
                ? _value.moduloId
                : moduloId // ignore: cast_nullable_to_non_nullable
                      as int,
            valore: null == valore
                ? _value.valore
                : valore // ignore: cast_nullable_to_non_nullable
                      as double,
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as TipoVoto,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$VotoRequestImplCopyWith<$Res>
    implements $VotoRequestCopyWith<$Res> {
  factory _$$VotoRequestImplCopyWith(
    _$VotoRequestImpl value,
    $Res Function(_$VotoRequestImpl) then,
  ) = __$$VotoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studenteId,
    int moduloId,
    double valore,
    TipoVoto tipo,
    String? note,
  });
}

/// @nodoc
class __$$VotoRequestImplCopyWithImpl<$Res>
    extends _$VotoRequestCopyWithImpl<$Res, _$VotoRequestImpl>
    implements _$$VotoRequestImplCopyWith<$Res> {
  __$$VotoRequestImplCopyWithImpl(
    _$VotoRequestImpl _value,
    $Res Function(_$VotoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of VotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? moduloId = null,
    Object? valore = null,
    Object? tipo = null,
    Object? note = freezed,
  }) {
    return _then(
      _$VotoRequestImpl(
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        moduloId: null == moduloId
            ? _value.moduloId
            : moduloId // ignore: cast_nullable_to_non_nullable
                  as int,
        valore: null == valore
            ? _value.valore
            : valore // ignore: cast_nullable_to_non_nullable
                  as double,
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as TipoVoto,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$VotoRequestImpl implements _VotoRequest {
  const _$VotoRequestImpl({
    required this.studenteId,
    required this.moduloId,
    required this.valore,
    required this.tipo,
    this.note,
  });

  factory _$VotoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$VotoRequestImplFromJson(json);

  @override
  final int studenteId;
  @override
  final int moduloId;

  /// Valore del voto in scala 0.0-10.0.
  @override
  final double valore;
  @override
  final TipoVoto tipo;
  @override
  final String? note;

  @override
  String toString() {
    return 'VotoRequest(studenteId: $studenteId, moduloId: $moduloId, valore: $valore, tipo: $tipo, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$VotoRequestImpl &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.moduloId, moduloId) ||
                other.moduloId == moduloId) &&
            (identical(other.valore, valore) || other.valore == valore) &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, studenteId, moduloId, valore, tipo, note);

  /// Create a copy of VotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$VotoRequestImplCopyWith<_$VotoRequestImpl> get copyWith =>
      __$$VotoRequestImplCopyWithImpl<_$VotoRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$VotoRequestImplToJson(this);
  }
}

abstract class _VotoRequest implements VotoRequest {
  const factory _VotoRequest({
    required final int studenteId,
    required final int moduloId,
    required final double valore,
    required final TipoVoto tipo,
    final String? note,
  }) = _$VotoRequestImpl;

  factory _VotoRequest.fromJson(Map<String, dynamic> json) =
      _$VotoRequestImpl.fromJson;

  @override
  int get studenteId;
  @override
  int get moduloId;

  /// Valore del voto in scala 0.0-10.0.
  @override
  double get valore;
  @override
  TipoVoto get tipo;
  @override
  String? get note;

  /// Create a copy of VotoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$VotoRequestImplCopyWith<_$VotoRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
