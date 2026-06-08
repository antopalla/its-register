// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aggiorna_stato_iscrizione_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AggiornaStatoIscrizioneRequest _$AggiornaStatoIscrizioneRequestFromJson(
  Map<String, dynamic> json,
) {
  return _AggiornaStatoIscrizioneRequest.fromJson(json);
}

/// @nodoc
mixin _$AggiornaStatoIscrizioneRequest {
  StatoIscrizione get stato => throw _privateConstructorUsedError;
  String? get motivoFine => throw _privateConstructorUsedError;

  /// Serializes this AggiornaStatoIscrizioneRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AggiornaStatoIscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AggiornaStatoIscrizioneRequestCopyWith<AggiornaStatoIscrizioneRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AggiornaStatoIscrizioneRequestCopyWith<$Res> {
  factory $AggiornaStatoIscrizioneRequestCopyWith(
    AggiornaStatoIscrizioneRequest value,
    $Res Function(AggiornaStatoIscrizioneRequest) then,
  ) =
      _$AggiornaStatoIscrizioneRequestCopyWithImpl<
        $Res,
        AggiornaStatoIscrizioneRequest
      >;
  @useResult
  $Res call({StatoIscrizione stato, String? motivoFine});
}

/// @nodoc
class _$AggiornaStatoIscrizioneRequestCopyWithImpl<
  $Res,
  $Val extends AggiornaStatoIscrizioneRequest
>
    implements $AggiornaStatoIscrizioneRequestCopyWith<$Res> {
  _$AggiornaStatoIscrizioneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AggiornaStatoIscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stato = null, Object? motivoFine = freezed}) {
    return _then(
      _value.copyWith(
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as StatoIscrizione,
            motivoFine: freezed == motivoFine
                ? _value.motivoFine
                : motivoFine // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AggiornaStatoIscrizioneRequestImplCopyWith<$Res>
    implements $AggiornaStatoIscrizioneRequestCopyWith<$Res> {
  factory _$$AggiornaStatoIscrizioneRequestImplCopyWith(
    _$AggiornaStatoIscrizioneRequestImpl value,
    $Res Function(_$AggiornaStatoIscrizioneRequestImpl) then,
  ) = __$$AggiornaStatoIscrizioneRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({StatoIscrizione stato, String? motivoFine});
}

/// @nodoc
class __$$AggiornaStatoIscrizioneRequestImplCopyWithImpl<$Res>
    extends
        _$AggiornaStatoIscrizioneRequestCopyWithImpl<
          $Res,
          _$AggiornaStatoIscrizioneRequestImpl
        >
    implements _$$AggiornaStatoIscrizioneRequestImplCopyWith<$Res> {
  __$$AggiornaStatoIscrizioneRequestImplCopyWithImpl(
    _$AggiornaStatoIscrizioneRequestImpl _value,
    $Res Function(_$AggiornaStatoIscrizioneRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AggiornaStatoIscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? stato = null, Object? motivoFine = freezed}) {
    return _then(
      _$AggiornaStatoIscrizioneRequestImpl(
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as StatoIscrizione,
        motivoFine: freezed == motivoFine
            ? _value.motivoFine
            : motivoFine // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AggiornaStatoIscrizioneRequestImpl
    implements _AggiornaStatoIscrizioneRequest {
  const _$AggiornaStatoIscrizioneRequestImpl({
    required this.stato,
    this.motivoFine,
  });

  factory _$AggiornaStatoIscrizioneRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$AggiornaStatoIscrizioneRequestImplFromJson(json);

  @override
  final StatoIscrizione stato;
  @override
  final String? motivoFine;

  @override
  String toString() {
    return 'AggiornaStatoIscrizioneRequest(stato: $stato, motivoFine: $motivoFine)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AggiornaStatoIscrizioneRequestImpl &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.motivoFine, motivoFine) ||
                other.motivoFine == motivoFine));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, stato, motivoFine);

  /// Create a copy of AggiornaStatoIscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AggiornaStatoIscrizioneRequestImplCopyWith<
    _$AggiornaStatoIscrizioneRequestImpl
  >
  get copyWith =>
      __$$AggiornaStatoIscrizioneRequestImplCopyWithImpl<
        _$AggiornaStatoIscrizioneRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$AggiornaStatoIscrizioneRequestImplToJson(this);
  }
}

abstract class _AggiornaStatoIscrizioneRequest
    implements AggiornaStatoIscrizioneRequest {
  const factory _AggiornaStatoIscrizioneRequest({
    required final StatoIscrizione stato,
    final String? motivoFine,
  }) = _$AggiornaStatoIscrizioneRequestImpl;

  factory _AggiornaStatoIscrizioneRequest.fromJson(Map<String, dynamic> json) =
      _$AggiornaStatoIscrizioneRequestImpl.fromJson;

  @override
  StatoIscrizione get stato;
  @override
  String? get motivoFine;

  /// Create a copy of AggiornaStatoIscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AggiornaStatoIscrizioneRequestImplCopyWith<
    _$AggiornaStatoIscrizioneRequestImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
