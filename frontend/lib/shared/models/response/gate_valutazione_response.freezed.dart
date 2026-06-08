// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'gate_valutazione_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

GateValutazioneResponse _$GateValutazioneResponseFromJson(
  Map<String, dynamic> json,
) {
  return _GateValutazioneResponse.fromJson(json);
}

/// @nodoc
mixin _$GateValutazioneResponse {
  /// true se tutte le lezioni sono COMPLETATA e le ore completate >= oreRichieste.
  bool get sbloccata => throw _privateConstructorUsedError;

  /// Ore completate (somma delle durate delle lezioni COMPLETATA).
  int get oreCompletate => throw _privateConstructorUsedError;

  /// Ore totali richieste dal modulo.
  int get oreRichieste => throw _privateConstructorUsedError;

  /// Serializes this GateValutazioneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of GateValutazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $GateValutazioneResponseCopyWith<GateValutazioneResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $GateValutazioneResponseCopyWith<$Res> {
  factory $GateValutazioneResponseCopyWith(
    GateValutazioneResponse value,
    $Res Function(GateValutazioneResponse) then,
  ) = _$GateValutazioneResponseCopyWithImpl<$Res, GateValutazioneResponse>;
  @useResult
  $Res call({bool sbloccata, int oreCompletate, int oreRichieste});
}

/// @nodoc
class _$GateValutazioneResponseCopyWithImpl<
  $Res,
  $Val extends GateValutazioneResponse
>
    implements $GateValutazioneResponseCopyWith<$Res> {
  _$GateValutazioneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of GateValutazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sbloccata = null,
    Object? oreCompletate = null,
    Object? oreRichieste = null,
  }) {
    return _then(
      _value.copyWith(
            sbloccata: null == sbloccata
                ? _value.sbloccata
                : sbloccata // ignore: cast_nullable_to_non_nullable
                      as bool,
            oreCompletate: null == oreCompletate
                ? _value.oreCompletate
                : oreCompletate // ignore: cast_nullable_to_non_nullable
                      as int,
            oreRichieste: null == oreRichieste
                ? _value.oreRichieste
                : oreRichieste // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$GateValutazioneResponseImplCopyWith<$Res>
    implements $GateValutazioneResponseCopyWith<$Res> {
  factory _$$GateValutazioneResponseImplCopyWith(
    _$GateValutazioneResponseImpl value,
    $Res Function(_$GateValutazioneResponseImpl) then,
  ) = __$$GateValutazioneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({bool sbloccata, int oreCompletate, int oreRichieste});
}

/// @nodoc
class __$$GateValutazioneResponseImplCopyWithImpl<$Res>
    extends
        _$GateValutazioneResponseCopyWithImpl<
          $Res,
          _$GateValutazioneResponseImpl
        >
    implements _$$GateValutazioneResponseImplCopyWith<$Res> {
  __$$GateValutazioneResponseImplCopyWithImpl(
    _$GateValutazioneResponseImpl _value,
    $Res Function(_$GateValutazioneResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of GateValutazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? sbloccata = null,
    Object? oreCompletate = null,
    Object? oreRichieste = null,
  }) {
    return _then(
      _$GateValutazioneResponseImpl(
        sbloccata: null == sbloccata
            ? _value.sbloccata
            : sbloccata // ignore: cast_nullable_to_non_nullable
                  as bool,
        oreCompletate: null == oreCompletate
            ? _value.oreCompletate
            : oreCompletate // ignore: cast_nullable_to_non_nullable
                  as int,
        oreRichieste: null == oreRichieste
            ? _value.oreRichieste
            : oreRichieste // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$GateValutazioneResponseImpl implements _GateValutazioneResponse {
  const _$GateValutazioneResponseImpl({
    required this.sbloccata,
    required this.oreCompletate,
    required this.oreRichieste,
  });

  factory _$GateValutazioneResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$GateValutazioneResponseImplFromJson(json);

  /// true se tutte le lezioni sono COMPLETATA e le ore completate >= oreRichieste.
  @override
  final bool sbloccata;

  /// Ore completate (somma delle durate delle lezioni COMPLETATA).
  @override
  final int oreCompletate;

  /// Ore totali richieste dal modulo.
  @override
  final int oreRichieste;

  @override
  String toString() {
    return 'GateValutazioneResponse(sbloccata: $sbloccata, oreCompletate: $oreCompletate, oreRichieste: $oreRichieste)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$GateValutazioneResponseImpl &&
            (identical(other.sbloccata, sbloccata) ||
                other.sbloccata == sbloccata) &&
            (identical(other.oreCompletate, oreCompletate) ||
                other.oreCompletate == oreCompletate) &&
            (identical(other.oreRichieste, oreRichieste) ||
                other.oreRichieste == oreRichieste));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, sbloccata, oreCompletate, oreRichieste);

  /// Create a copy of GateValutazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$GateValutazioneResponseImplCopyWith<_$GateValutazioneResponseImpl>
  get copyWith =>
      __$$GateValutazioneResponseImplCopyWithImpl<
        _$GateValutazioneResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$GateValutazioneResponseImplToJson(this);
  }
}

abstract class _GateValutazioneResponse implements GateValutazioneResponse {
  const factory _GateValutazioneResponse({
    required final bool sbloccata,
    required final int oreCompletate,
    required final int oreRichieste,
  }) = _$GateValutazioneResponseImpl;

  factory _GateValutazioneResponse.fromJson(Map<String, dynamic> json) =
      _$GateValutazioneResponseImpl.fromJson;

  /// true se tutte le lezioni sono COMPLETATA e le ore completate >= oreRichieste.
  @override
  bool get sbloccata;

  /// Ore completate (somma delle durate delle lezioni COMPLETATA).
  @override
  int get oreCompletate;

  /// Ore totali richieste dal modulo.
  @override
  int get oreRichieste;

  /// Create a copy of GateValutazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$GateValutazioneResponseImplCopyWith<_$GateValutazioneResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
