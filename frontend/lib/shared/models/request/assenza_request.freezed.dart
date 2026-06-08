// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'assenza_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AssenzaRequest _$AssenzaRequestFromJson(Map<String, dynamic> json) {
  return _AssenzaRequest.fromJson(json);
}

/// @nodoc
mixin _$AssenzaRequest {
  int get studenteId => throw _privateConstructorUsedError;
  TipoAssenza get tipo => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioInizio => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioFine => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this AssenzaRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AssenzaRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AssenzaRequestCopyWith<AssenzaRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AssenzaRequestCopyWith<$Res> {
  factory $AssenzaRequestCopyWith(
    AssenzaRequest value,
    $Res Function(AssenzaRequest) then,
  ) = _$AssenzaRequestCopyWithImpl<$Res, AssenzaRequest>;
  @useResult
  $Res call({
    int studenteId,
    TipoAssenza tipo,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
    String? note,
  });
}

/// @nodoc
class _$AssenzaRequestCopyWithImpl<$Res, $Val extends AssenzaRequest>
    implements $AssenzaRequestCopyWith<$Res> {
  _$AssenzaRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AssenzaRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? tipo = null,
    Object? orarioInizio = freezed,
    Object? orarioFine = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as TipoAssenza,
            orarioInizio: freezed == orarioInizio
                ? _value.orarioInizio
                : orarioInizio // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
            orarioFine: freezed == orarioFine
                ? _value.orarioFine
                : orarioFine // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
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
abstract class _$$AssenzaRequestImplCopyWith<$Res>
    implements $AssenzaRequestCopyWith<$Res> {
  factory _$$AssenzaRequestImplCopyWith(
    _$AssenzaRequestImpl value,
    $Res Function(_$AssenzaRequestImpl) then,
  ) = __$$AssenzaRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studenteId,
    TipoAssenza tipo,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
    String? note,
  });
}

/// @nodoc
class __$$AssenzaRequestImplCopyWithImpl<$Res>
    extends _$AssenzaRequestCopyWithImpl<$Res, _$AssenzaRequestImpl>
    implements _$$AssenzaRequestImplCopyWith<$Res> {
  __$$AssenzaRequestImplCopyWithImpl(
    _$AssenzaRequestImpl _value,
    $Res Function(_$AssenzaRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AssenzaRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? tipo = null,
    Object? orarioInizio = freezed,
    Object? orarioFine = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _$AssenzaRequestImpl(
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as TipoAssenza,
        orarioInizio: freezed == orarioInizio
            ? _value.orarioInizio
            : orarioInizio // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
        orarioFine: freezed == orarioFine
            ? _value.orarioFine
            : orarioFine // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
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
class _$AssenzaRequestImpl implements _AssenzaRequest {
  const _$AssenzaRequestImpl({
    required this.studenteId,
    required this.tipo,
    @NullableLocalTimeConverter() this.orarioInizio,
    @NullableLocalTimeConverter() this.orarioFine,
    this.note,
  });

  factory _$AssenzaRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AssenzaRequestImplFromJson(json);

  @override
  final int studenteId;
  @override
  final TipoAssenza tipo;
  @override
  @NullableLocalTimeConverter()
  final TimeOfDay? orarioInizio;
  @override
  @NullableLocalTimeConverter()
  final TimeOfDay? orarioFine;
  @override
  final String? note;

  @override
  String toString() {
    return 'AssenzaRequest(studenteId: $studenteId, tipo: $tipo, orarioInizio: $orarioInizio, orarioFine: $orarioFine, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AssenzaRequestImpl &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.orarioInizio, orarioInizio) ||
                other.orarioInizio == orarioInizio) &&
            (identical(other.orarioFine, orarioFine) ||
                other.orarioFine == orarioFine) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studenteId,
    tipo,
    orarioInizio,
    orarioFine,
    note,
  );

  /// Create a copy of AssenzaRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AssenzaRequestImplCopyWith<_$AssenzaRequestImpl> get copyWith =>
      __$$AssenzaRequestImplCopyWithImpl<_$AssenzaRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AssenzaRequestImplToJson(this);
  }
}

abstract class _AssenzaRequest implements AssenzaRequest {
  const factory _AssenzaRequest({
    required final int studenteId,
    required final TipoAssenza tipo,
    @NullableLocalTimeConverter() final TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() final TimeOfDay? orarioFine,
    final String? note,
  }) = _$AssenzaRequestImpl;

  factory _AssenzaRequest.fromJson(Map<String, dynamic> json) =
      _$AssenzaRequestImpl.fromJson;

  @override
  int get studenteId;
  @override
  TipoAssenza get tipo;
  @override
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioInizio;
  @override
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioFine;
  @override
  String? get note;

  /// Create a copy of AssenzaRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AssenzaRequestImplCopyWith<_$AssenzaRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
