// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'diario_bordo_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DiarioBordoResponse _$DiarioBordoResponseFromJson(Map<String, dynamic> json) {
  return _DiarioBordoResponse.fromJson(json);
}

/// @nodoc
mixin _$DiarioBordoResponse {
  int get id => throw _privateConstructorUsedError;

  /// Data voce in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;
  String get attivita => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioInizio => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioFine => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  String? get osservazioni => throw _privateConstructorUsedError;
  int get stageId => throw _privateConstructorUsedError;

  /// Serializes this DiarioBordoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DiarioBordoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DiarioBordoResponseCopyWith<DiarioBordoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DiarioBordoResponseCopyWith<$Res> {
  factory $DiarioBordoResponseCopyWith(
    DiarioBordoResponse value,
    $Res Function(DiarioBordoResponse) then,
  ) = _$DiarioBordoResponseCopyWithImpl<$Res, DiarioBordoResponse>;
  @useResult
  $Res call({
    int id,
    String data,
    String attivita,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
    String stato,
    String? osservazioni,
    int stageId,
  });
}

/// @nodoc
class _$DiarioBordoResponseCopyWithImpl<$Res, $Val extends DiarioBordoResponse>
    implements $DiarioBordoResponseCopyWith<$Res> {
  _$DiarioBordoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DiarioBordoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? attivita = null,
    Object? orarioInizio = freezed,
    Object? orarioFine = freezed,
    Object? stato = null,
    Object? osservazioni = freezed,
    Object? stageId = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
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
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            osservazioni: freezed == osservazioni
                ? _value.osservazioni
                : osservazioni // ignore: cast_nullable_to_non_nullable
                      as String?,
            stageId: null == stageId
                ? _value.stageId
                : stageId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DiarioBordoResponseImplCopyWith<$Res>
    implements $DiarioBordoResponseCopyWith<$Res> {
  factory _$$DiarioBordoResponseImplCopyWith(
    _$DiarioBordoResponseImpl value,
    $Res Function(_$DiarioBordoResponseImpl) then,
  ) = __$$DiarioBordoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String data,
    String attivita,
    @NullableLocalTimeConverter() TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() TimeOfDay? orarioFine,
    String stato,
    String? osservazioni,
    int stageId,
  });
}

/// @nodoc
class __$$DiarioBordoResponseImplCopyWithImpl<$Res>
    extends _$DiarioBordoResponseCopyWithImpl<$Res, _$DiarioBordoResponseImpl>
    implements _$$DiarioBordoResponseImplCopyWith<$Res> {
  __$$DiarioBordoResponseImplCopyWithImpl(
    _$DiarioBordoResponseImpl _value,
    $Res Function(_$DiarioBordoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DiarioBordoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? attivita = null,
    Object? orarioInizio = freezed,
    Object? orarioFine = freezed,
    Object? stato = null,
    Object? osservazioni = freezed,
    Object? stageId = null,
  }) {
    return _then(
      _$DiarioBordoResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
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
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        osservazioni: freezed == osservazioni
            ? _value.osservazioni
            : osservazioni // ignore: cast_nullable_to_non_nullable
                  as String?,
        stageId: null == stageId
            ? _value.stageId
            : stageId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DiarioBordoResponseImpl implements _DiarioBordoResponse {
  const _$DiarioBordoResponseImpl({
    required this.id,
    required this.data,
    required this.attivita,
    @NullableLocalTimeConverter() this.orarioInizio,
    @NullableLocalTimeConverter() this.orarioFine,
    required this.stato,
    this.osservazioni,
    required this.stageId,
  });

  factory _$DiarioBordoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DiarioBordoResponseImplFromJson(json);

  @override
  final int id;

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
  final String stato;
  @override
  final String? osservazioni;
  @override
  final int stageId;

  @override
  String toString() {
    return 'DiarioBordoResponse(id: $id, data: $data, attivita: $attivita, orarioInizio: $orarioInizio, orarioFine: $orarioFine, stato: $stato, osservazioni: $osservazioni, stageId: $stageId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DiarioBordoResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.attivita, attivita) ||
                other.attivita == attivita) &&
            (identical(other.orarioInizio, orarioInizio) ||
                other.orarioInizio == orarioInizio) &&
            (identical(other.orarioFine, orarioFine) ||
                other.orarioFine == orarioFine) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.osservazioni, osservazioni) ||
                other.osservazioni == osservazioni) &&
            (identical(other.stageId, stageId) || other.stageId == stageId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    data,
    attivita,
    orarioInizio,
    orarioFine,
    stato,
    osservazioni,
    stageId,
  );

  /// Create a copy of DiarioBordoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DiarioBordoResponseImplCopyWith<_$DiarioBordoResponseImpl> get copyWith =>
      __$$DiarioBordoResponseImplCopyWithImpl<_$DiarioBordoResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DiarioBordoResponseImplToJson(this);
  }
}

abstract class _DiarioBordoResponse implements DiarioBordoResponse {
  const factory _DiarioBordoResponse({
    required final int id,
    required final String data,
    required final String attivita,
    @NullableLocalTimeConverter() final TimeOfDay? orarioInizio,
    @NullableLocalTimeConverter() final TimeOfDay? orarioFine,
    required final String stato,
    final String? osservazioni,
    required final int stageId,
  }) = _$DiarioBordoResponseImpl;

  factory _DiarioBordoResponse.fromJson(Map<String, dynamic> json) =
      _$DiarioBordoResponseImpl.fromJson;

  @override
  int get id;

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
  @override
  String get stato;
  @override
  String? get osservazioni;
  @override
  int get stageId;

  /// Create a copy of DiarioBordoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DiarioBordoResponseImplCopyWith<_$DiarioBordoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
