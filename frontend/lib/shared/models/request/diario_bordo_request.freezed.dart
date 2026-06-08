// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diario_bordo_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DiarioBordoRequest _$DiarioBordoRequestFromJson(Map<String, dynamic> json) {
  return _DiarioBordoRequest.fromJson(json);
}

/// @nodoc
mixin _$DiarioBordoRequest {
  /// Data voce in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;
  String get attivita => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioInizio => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioFine => throw _privateConstructorUsedError;

  /// Serializes this DiarioBordoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DiarioBordoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DiarioBordoRequestCopyWith<DiarioBordoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiarioBordoRequestCopyWith<$Res> {
  factory $DiarioBordoRequestCopyWith(
    DiarioBordoRequest value,
    $Res Function(DiarioBordoRequest) then,
  ) = _$DiarioBordoRequestCopyWithImpl<$Res, DiarioBordoRequest>;
  @useResult
  $Res call({
    String data,
    String attivita,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
  });
}

/// @nodoc
class _$DiarioBordoRequestCopyWithImpl<$Res, $Val extends DiarioBordoRequest>
    implements $DiarioBordoRequestCopyWith<$Res> {
  _$DiarioBordoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DiarioBordoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? attivita = null,
    Object? orarioInizio = freezed,
    Object? orarioFine = freezed,
  }) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as String,
            attivita: null == attivita
                ? _value.attivita
                : attivita // ignore: cast_nullable_to_non_nullable
                      as String,
            orarioInizio: freezed == orarioInizio
                ? _value.orarioInizio
                : orarioInizio // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
            orarioFine: freezed == orarioFine
                ? _value.orarioFine
                : orarioFine // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DiarioBordoRequestImplCopyWith<$Res>
    implements $DiarioBordoRequestCopyWith<$Res> {
  factory _$$DiarioBordoRequestImplCopyWith(
    _$DiarioBordoRequestImpl value,
    $Res Function(_$DiarioBordoRequestImpl) then,
  ) = __$$DiarioBordoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String data,
    String attivita,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
  });
}

/// @nodoc
class __$$DiarioBordoRequestImplCopyWithImpl<$Res>
    extends _$DiarioBordoRequestCopyWithImpl<$Res, _$DiarioBordoRequestImpl>
    implements _$$DiarioBordoRequestImplCopyWith<$Res> {
  __$$DiarioBordoRequestImplCopyWithImpl(
    _$DiarioBordoRequestImpl _value,
    $Res Function(_$DiarioBordoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DiarioBordoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? attivita = null,
    Object? orarioInizio = freezed,
    Object? orarioFine = freezed,
  }) {
    return _then(
      _$DiarioBordoRequestImpl(
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
        attivita: null == attivita
            ? _value.attivita
            : attivita // ignore: cast_nullable_to_non_nullable
                  as String,
        orarioInizio: freezed == orarioInizio
            ? _value.orarioInizio
            : orarioInizio // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
        orarioFine: freezed == orarioFine
            ? _value.orarioFine
            : orarioFine // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DiarioBordoRequestImpl implements _DiarioBordoRequest {
  const _$DiarioBordoRequestImpl({
    required this.data,
    required this.attivita,
    @NullableLocalTimeConverter() this.orarioInizio,
    @NullableLocalTimeConverter() this.orarioFine,
  });

  factory _$DiarioBordoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DiarioBordoRequestImplFromJson(json);

  /// Data voce in formato YYYY-MM-DD.
  @override
  final String data;
  @override
  final String attivita;
  @override
  @NullableLocalTimeConverter()
  final TimeOfDay? orarioInizio;
  @override
  @NullableLocalTimeConverter()
  final TimeOfDay? orarioFine;

  @override
  String toString() {
    return 'DiarioBordoRequest(data: $data, attivita: $attivita, orarioInizio: $orarioInizio, orarioFine: $orarioFine)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiarioBordoRequestImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.attivita, attivita) ||
                other.attivita == attivita) &&
            (identical(other.orarioInizio, orarioInizio) ||
                other.orarioInizio == orarioInizio) &&
            (identical(other.orarioFine, orarioFine) ||
                other.orarioFine == orarioFine));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, data, attivita, orarioInizio, orarioFine);

  /// Create a copy of DiarioBordoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DiarioBordoRequestImplCopyWith<_$DiarioBordoRequestImpl> get copyWith =>
      __$$DiarioBordoRequestImplCopyWithImpl<_$DiarioBordoRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DiarioBordoRequestImplToJson(this);
  }
}

abstract class _DiarioBordoRequest implements DiarioBordoRequest {
  const factory _DiarioBordoRequest({
    required final String data,
    required final String attivita,
    @NullableLocalTimeConverter() final TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() final TimeOfDay? orarioFine,
  }) = _$DiarioBordoRequestImpl;

  factory _DiarioBordoRequest.fromJson(Map<String, dynamic> json) =
      _$DiarioBordoRequestImpl.fromJson;

  /// Data voce in formato YYYY-MM-DD.
  @override
  String get data;
  @override
  String get attivita;
  @override
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioInizio;
  @override
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioFine;

  /// Create a copy of DiarioBordoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DiarioBordoRequestImplCopyWith<_$DiarioBordoRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
