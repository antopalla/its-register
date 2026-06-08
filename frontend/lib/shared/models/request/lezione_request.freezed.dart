// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lezione_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LezioneRequest _$LezioneRequestFromJson(Map<String, dynamic> json) {
  return _LezioneRequest.fromJson(json);
}

/// @nodoc
mixin _$LezioneRequest {
  int get moduloId => throw _privateConstructorUsedError;
  int get edizioneId => throw _privateConstructorUsedError;

  /// Data lezione in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;

  /// Orario inizio in formato HH:mm (es. '09:00').
  String get orarioInizio => throw _privateConstructorUsedError;

  /// Orario fine in formato HH:mm (es. '11:00').
  String get orarioFine => throw _privateConstructorUsedError;
  String get argomento => throw _privateConstructorUsedError;
  String? get esercizi => throw _privateConstructorUsedError;

  /// Serializes this LezioneRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LezioneRequestCopyWith<LezioneRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LezioneRequestCopyWith<$Res> {
  factory $LezioneRequestCopyWith(
    LezioneRequest value,
    $Res Function(LezioneRequest) then,
  ) = _$LezioneRequestCopyWithImpl<$Res, LezioneRequest>;
  @useResult
  $Res call({
    int moduloId,
    int edizioneId,
    String data,
    String orarioInizio,
    String orarioFine,
    String argomento,
    String? esercizi,
  });
}

/// @nodoc
class _$LezioneRequestCopyWithImpl<$Res, $Val extends LezioneRequest>
    implements $LezioneRequestCopyWith<$Res> {
  _$LezioneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? moduloId = null,
    Object? edizioneId = null,
    Object? data = null,
    Object? orarioInizio = null,
    Object? orarioFine = null,
    Object? argomento = null,
    Object? esercizi = freezed,
  }) {
    return _then(
      _value.copyWith(
            moduloId: null == moduloId
                ? _value.moduloId
                : moduloId // ignore: cast_nullable_to_non_nullable
                      as int,
            edizioneId: null == edizioneId
                ? _value.edizioneId
                : edizioneId // ignore: cast_nullable_to_non_nullable
                      as int,
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as String,
            orarioInizio: null == orarioInizio
                ? _value.orarioInizio
                : orarioInizio // ignore: cast_nullable_to_non_nullable
                      as String,
            orarioFine: null == orarioFine
                ? _value.orarioFine
                : orarioFine // ignore: cast_nullable_to_non_nullable
                      as String,
            argomento: null == argomento
                ? _value.argomento
                : argomento // ignore: cast_nullable_to_non_nullable
                      as String,
            esercizi: freezed == esercizi
                ? _value.esercizi
                : esercizi // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LezioneRequestImplCopyWith<$Res>
    implements $LezioneRequestCopyWith<$Res> {
  factory _$$LezioneRequestImplCopyWith(
    _$LezioneRequestImpl value,
    $Res Function(_$LezioneRequestImpl) then,
  ) = __$$LezioneRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int moduloId,
    int edizioneId,
    String data,
    String orarioInizio,
    String orarioFine,
    String argomento,
    String? esercizi,
  });
}

/// @nodoc
class __$$LezioneRequestImplCopyWithImpl<$Res>
    extends _$LezioneRequestCopyWithImpl<$Res, _$LezioneRequestImpl>
    implements _$$LezioneRequestImplCopyWith<$Res> {
  __$$LezioneRequestImplCopyWithImpl(
    _$LezioneRequestImpl _value,
    $Res Function(_$LezioneRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? moduloId = null,
    Object? edizioneId = null,
    Object? data = null,
    Object? orarioInizio = null,
    Object? orarioFine = null,
    Object? argomento = null,
    Object? esercizi = freezed,
  }) {
    return _then(
      _$LezioneRequestImpl(
        moduloId: null == moduloId
            ? _value.moduloId
            : moduloId // ignore: cast_nullable_to_non_nullable
                  as int,
        edizioneId: null == edizioneId
            ? _value.edizioneId
            : edizioneId // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
        orarioInizio: null == orarioInizio
            ? _value.orarioInizio
            : orarioInizio // ignore: cast_nullable_to_non_nullable
                  as String,
        orarioFine: null == orarioFine
            ? _value.orarioFine
            : orarioFine // ignore: cast_nullable_to_non_nullable
                  as String,
        argomento: null == argomento
            ? _value.argomento
            : argomento // ignore: cast_nullable_to_non_nullable
                  as String,
        esercizi: freezed == esercizi
            ? _value.esercizi
            : esercizi // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LezioneRequestImpl implements _LezioneRequest {
  const _$LezioneRequestImpl({
    required this.moduloId,
    required this.edizioneId,
    required this.data,
    required this.orarioInizio,
    required this.orarioFine,
    required this.argomento,
    this.esercizi,
  });

  factory _$LezioneRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$LezioneRequestImplFromJson(json);

  @override
  final int moduloId;
  @override
  final int edizioneId;

  /// Data lezione in formato YYYY-MM-DD.
  @override
  final String data;

  /// Orario inizio in formato HH:mm (es. '09:00').
  @override
  final String orarioInizio;

  /// Orario fine in formato HH:mm (es. '11:00').
  @override
  final String orarioFine;
  @override
  final String argomento;
  @override
  final String? esercizi;

  @override
  String toString() {
    return 'LezioneRequest(moduloId: $moduloId, edizioneId: $edizioneId, data: $data, orarioInizio: $orarioInizio, orarioFine: $orarioFine, argomento: $argomento, esercizi: $esercizi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LezioneRequestImpl &&
            (identical(other.moduloId, moduloId) ||
                other.moduloId == moduloId) &&
            (identical(other.edizioneId, edizioneId) ||
                other.edizioneId == edizioneId) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.orarioInizio, orarioInizio) ||
                other.orarioInizio == orarioInizio) &&
            (identical(other.orarioFine, orarioFine) ||
                other.orarioFine == orarioFine) &&
            (identical(other.argomento, argomento) ||
                other.argomento == argomento) &&
            (identical(other.esercizi, esercizi) ||
                other.esercizi == esercizi));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    moduloId,
    edizioneId,
    data,
    orarioInizio,
    orarioFine,
    argomento,
    esercizi,
  );

  /// Create a copy of LezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LezioneRequestImplCopyWith<_$LezioneRequestImpl> get copyWith =>
      __$$LezioneRequestImplCopyWithImpl<_$LezioneRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LezioneRequestImplToJson(this);
  }
}

abstract class _LezioneRequest implements LezioneRequest {
  const factory _LezioneRequest({
    required final int moduloId,
    required final int edizioneId,
    required final String data,
    required final String orarioInizio,
    required final String orarioFine,
    required final String argomento,
    final String? esercizi,
  }) = _$LezioneRequestImpl;

  factory _LezioneRequest.fromJson(Map<String, dynamic> json) =
      _$LezioneRequestImpl.fromJson;

  @override
  int get moduloId;
  @override
  int get edizioneId;

  /// Data lezione in formato YYYY-MM-DD.
  @override
  String get data;

  /// Orario inizio in formato HH:mm (es. '09:00').
  @override
  String get orarioInizio;

  /// Orario fine in formato HH:mm (es. '11:00').
  @override
  String get orarioFine;
  @override
  String get argomento;
  @override
  String? get esercizi;

  /// Create a copy of LezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LezioneRequestImplCopyWith<_$LezioneRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
