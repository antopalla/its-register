// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'circolare_destinatario_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CircolareDestinatarioRequest _$CircolareDestinatarioRequestFromJson(
  Map<String, dynamic> json,
) {
  return _CircolareDestinatarioRequest.fromJson(json);
}

/// @nodoc
mixin _$CircolareDestinatarioRequest {
  TipoDestinatario get tipo => throw _privateConstructorUsedError;
  int? get edizioneId => throw _privateConstructorUsedError;

  /// Stringa ruolo (es. 'STUDENTE') usata quando tipo = RUOLO.
  String? get ruolo => throw _privateConstructorUsedError;
  int? get utenteId => throw _privateConstructorUsedError;

  /// Serializes this CircolareDestinatarioRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CircolareDestinatarioRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CircolareDestinatarioRequestCopyWith<CircolareDestinatarioRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CircolareDestinatarioRequestCopyWith<$Res> {
  factory $CircolareDestinatarioRequestCopyWith(
    CircolareDestinatarioRequest value,
    $Res Function(CircolareDestinatarioRequest) then,
  ) =
      _$CircolareDestinatarioRequestCopyWithImpl<
        $Res,
        CircolareDestinatarioRequest
      >;
  @useResult
  $Res call({
    TipoDestinatario tipo,
    int? edizioneId,
    String? ruolo,
    int? utenteId,
  });
}

/// @nodoc
class _$CircolareDestinatarioRequestCopyWithImpl<
  $Res,
  $Val extends CircolareDestinatarioRequest
>
    implements $CircolareDestinatarioRequestCopyWith<$Res> {
  _$CircolareDestinatarioRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CircolareDestinatarioRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tipo = null,
    Object? edizioneId = freezed,
    Object? ruolo = freezed,
    Object? utenteId = freezed,
  }) {
    return _then(
      _value.copyWith(
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as TipoDestinatario,
            edizioneId: freezed == edizioneId
                ? _value.edizioneId
                : edizioneId // ignore: cast_nullable_to_non_nullable
                      as int?,
            ruolo: freezed == ruolo
                ? _value.ruolo
                : ruolo // ignore: cast_nullable_to_non_nullable
                      as String?,
            utenteId: freezed == utenteId
                ? _value.utenteId
                : utenteId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CircolareDestinatarioRequestImplCopyWith<$Res>
    implements $CircolareDestinatarioRequestCopyWith<$Res> {
  factory _$$CircolareDestinatarioRequestImplCopyWith(
    _$CircolareDestinatarioRequestImpl value,
    $Res Function(_$CircolareDestinatarioRequestImpl) then,
  ) = __$$CircolareDestinatarioRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    TipoDestinatario tipo,
    int? edizioneId,
    String? ruolo,
    int? utenteId,
  });
}

/// @nodoc
class __$$CircolareDestinatarioRequestImplCopyWithImpl<$Res>
    extends
        _$CircolareDestinatarioRequestCopyWithImpl<
          $Res,
          _$CircolareDestinatarioRequestImpl
        >
    implements _$$CircolareDestinatarioRequestImplCopyWith<$Res> {
  __$$CircolareDestinatarioRequestImplCopyWithImpl(
    _$CircolareDestinatarioRequestImpl _value,
    $Res Function(_$CircolareDestinatarioRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CircolareDestinatarioRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tipo = null,
    Object? edizioneId = freezed,
    Object? ruolo = freezed,
    Object? utenteId = freezed,
  }) {
    return _then(
      _$CircolareDestinatarioRequestImpl(
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as TipoDestinatario,
        edizioneId: freezed == edizioneId
            ? _value.edizioneId
            : edizioneId // ignore: cast_nullable_to_non_nullable
                  as int?,
        ruolo: freezed == ruolo
            ? _value.ruolo
            : ruolo // ignore: cast_nullable_to_non_nullable
                  as String?,
        utenteId: freezed == utenteId
            ? _value.utenteId
            : utenteId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CircolareDestinatarioRequestImpl
    implements _CircolareDestinatarioRequest {
  const _$CircolareDestinatarioRequestImpl({
    required this.tipo,
    this.edizioneId,
    this.ruolo,
    this.utenteId,
  });

  factory _$CircolareDestinatarioRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$CircolareDestinatarioRequestImplFromJson(json);

  @override
  final TipoDestinatario tipo;
  @override
  final int? edizioneId;

  /// Stringa ruolo (es. 'STUDENTE') usata quando tipo = RUOLO.
  @override
  final String? ruolo;
  @override
  final int? utenteId;

  @override
  String toString() {
    return 'CircolareDestinatarioRequest(tipo: $tipo, edizioneId: $edizioneId, ruolo: $ruolo, utenteId: $utenteId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CircolareDestinatarioRequestImpl &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.edizioneId, edizioneId) ||
                other.edizioneId == edizioneId) &&
            (identical(other.ruolo, ruolo) || other.ruolo == ruolo) &&
            (identical(other.utenteId, utenteId) ||
                other.utenteId == utenteId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, tipo, edizioneId, ruolo, utenteId);

  /// Create a copy of CircolareDestinatarioRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CircolareDestinatarioRequestImplCopyWith<
    _$CircolareDestinatarioRequestImpl
  >
  get copyWith =>
      __$$CircolareDestinatarioRequestImplCopyWithImpl<
        _$CircolareDestinatarioRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CircolareDestinatarioRequestImplToJson(this);
  }
}

abstract class _CircolareDestinatarioRequest
    implements CircolareDestinatarioRequest {
  const factory _CircolareDestinatarioRequest({
    required final TipoDestinatario tipo,
    final int? edizioneId,
    final String? ruolo,
    final int? utenteId,
  }) = _$CircolareDestinatarioRequestImpl;

  factory _CircolareDestinatarioRequest.fromJson(Map<String, dynamic> json) =
      _$CircolareDestinatarioRequestImpl.fromJson;

  @override
  TipoDestinatario get tipo;
  @override
  int? get edizioneId;

  /// Stringa ruolo (es. 'STUDENTE') usata quando tipo = RUOLO.
  @override
  String? get ruolo;
  @override
  int? get utenteId;

  /// Create a copy of CircolareDestinatarioRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CircolareDestinatarioRequestImplCopyWith<
    _$CircolareDestinatarioRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
