// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lezione_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LezioneResponse _$LezioneResponseFromJson(Map<String, dynamic> json) {
  return _LezioneResponse.fromJson(json);
}

/// @nodoc
mixin _$LezioneResponse {
  int get id => throw _privateConstructorUsedError;

  /// Data lezione in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;
  @LocalTimeConverter()
  TimeOfDay get orarioInizio => throw _privateConstructorUsedError;
  @LocalTimeConverter()
  TimeOfDay get orarioFine => throw _privateConstructorUsedError;
  String get argomento => throw _privateConstructorUsedError;
  String? get esercizi => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  int get moduloId => throw _privateConstructorUsedError;
  String get moduloNome => throw _privateConstructorUsedError;
  int get moduloOreTotali => throw _privateConstructorUsedError;
  int get edizioneId => throw _privateConstructorUsedError;
  String get edizioneNome => throw _privateConstructorUsedError;

  /// Ore di assenza personali dello studente per questa lezione.
  /// Null per DOCENTE e altri ruoli — presente solo nella risposta di /api/lezioni/mie per STUDENTE.
  double? get oreAssenzaPersonale => throw _privateConstructorUsedError;

  /// Serializes this LezioneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LezioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LezioneResponseCopyWith<LezioneResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LezioneResponseCopyWith<$Res> {
  factory $LezioneResponseCopyWith(
    LezioneResponse value,
    $Res Function(LezioneResponse) then,
  ) = _$LezioneResponseCopyWithImpl<$Res, LezioneResponse>;
  @useResult
  $Res call({
    int id,
    String data,
    @LocalTimeConverter() TimeOfDay orarioInizio,
    @LocalTimeConverter() TimeOfDay orarioFine,
    String argomento,
    String? esercizi,
    String stato,
    int moduloId,
    String moduloNome,
    int moduloOreTotali,
    int edizioneId,
    String edizioneNome,
    double? oreAssenzaPersonale,
  });
}

/// @nodoc
class _$LezioneResponseCopyWithImpl<$Res, $Val extends LezioneResponse>
    implements $LezioneResponseCopyWith<$Res> {
  _$LezioneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LezioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? orarioInizio = null,
    Object? orarioFine = null,
    Object? argomento = null,
    Object? esercizi = freezed,
    Object? stato = null,
    Object? moduloId = null,
    Object? moduloNome = null,
    Object? moduloOreTotali = null,
    Object? edizioneId = null,
    Object? edizioneNome = null,
    Object? oreAssenzaPersonale = freezed,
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
            orarioInizio: null == orarioInizio
                ? _value.orarioInizio
                : orarioInizio // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay,
            orarioFine: null == orarioFine
                ? _value.orarioFine
                : orarioFine // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay,
            argomento: null == argomento
                ? _value.argomento
                : argomento // ignore: cast_nullable_to_non_nullable
                      as String,
            esercizi: freezed == esercizi
                ? _value.esercizi
                : esercizi // ignore: cast_nullable_to_non_nullable
                      as String?,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            moduloId: null == moduloId
                ? _value.moduloId
                : moduloId // ignore: cast_nullable_to_non_nullable
                      as int,
            moduloNome: null == moduloNome
                ? _value.moduloNome
                : moduloNome // ignore: cast_nullable_to_non_nullable
                      as String,
            moduloOreTotali: null == moduloOreTotali
                ? _value.moduloOreTotali
                : moduloOreTotali // ignore: cast_nullable_to_non_nullable
                      as int,
            edizioneId: null == edizioneId
                ? _value.edizioneId
                : edizioneId // ignore: cast_nullable_to_non_nullable
                      as int,
            edizioneNome: null == edizioneNome
                ? _value.edizioneNome
                : edizioneNome // ignore: cast_nullable_to_non_nullable
                      as String,
            oreAssenzaPersonale: freezed == oreAssenzaPersonale
                ? _value.oreAssenzaPersonale
                : oreAssenzaPersonale // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LezioneResponseImplCopyWith<$Res>
    implements $LezioneResponseCopyWith<$Res> {
  factory _$$LezioneResponseImplCopyWith(
    _$LezioneResponseImpl value,
    $Res Function(_$LezioneResponseImpl) then,
  ) = __$$LezioneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String data,
    @LocalTimeConverter() TimeOfDay orarioInizio,
    @LocalTimeConverter() TimeOfDay orarioFine,
    String argomento,
    String? esercizi,
    String stato,
    int moduloId,
    String moduloNome,
    int moduloOreTotali,
    int edizioneId,
    String edizioneNome,
    double? oreAssenzaPersonale,
  });
}

/// @nodoc
class __$$LezioneResponseImplCopyWithImpl<$Res>
    extends _$LezioneResponseCopyWithImpl<$Res, _$LezioneResponseImpl>
    implements _$$LezioneResponseImplCopyWith<$Res> {
  __$$LezioneResponseImplCopyWithImpl(
    _$LezioneResponseImpl _value,
    $Res Function(_$LezioneResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LezioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? orarioInizio = null,
    Object? orarioFine = null,
    Object? argomento = null,
    Object? esercizi = freezed,
    Object? stato = null,
    Object? moduloId = null,
    Object? moduloNome = null,
    Object? moduloOreTotali = null,
    Object? edizioneId = null,
    Object? edizioneNome = null,
    Object? oreAssenzaPersonale = freezed,
  }) {
    return _then(
      _$LezioneResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
        orarioInizio: null == orarioInizio
            ? _value.orarioInizio
            : orarioInizio // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay,
        orarioFine: null == orarioFine
            ? _value.orarioFine
            : orarioFine // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay,
        argomento: null == argomento
            ? _value.argomento
            : argomento // ignore: cast_nullable_to_non_nullable
                  as String,
        esercizi: freezed == esercizi
            ? _value.esercizi
            : esercizi // ignore: cast_nullable_to_non_nullable
                  as String?,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        moduloId: null == moduloId
            ? _value.moduloId
            : moduloId // ignore: cast_nullable_to_non_nullable
                  as int,
        moduloNome: null == moduloNome
            ? _value.moduloNome
            : moduloNome // ignore: cast_nullable_to_non_nullable
                  as String,
        moduloOreTotali: null == moduloOreTotali
            ? _value.moduloOreTotali
            : moduloOreTotali // ignore: cast_nullable_to_non_nullable
                  as int,
        edizioneId: null == edizioneId
            ? _value.edizioneId
            : edizioneId // ignore: cast_nullable_to_non_nullable
                  as int,
        edizioneNome: null == edizioneNome
            ? _value.edizioneNome
            : edizioneNome // ignore: cast_nullable_to_non_nullable
                  as String,
        oreAssenzaPersonale: freezed == oreAssenzaPersonale
            ? _value.oreAssenzaPersonale
            : oreAssenzaPersonale // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LezioneResponseImpl implements _LezioneResponse {
  const _$LezioneResponseImpl({
    required this.id,
    required this.data,
    @LocalTimeConverter() required this.orarioInizio,
    @LocalTimeConverter() required this.orarioFine,
    required this.argomento,
    this.esercizi,
    required this.stato,
    required this.moduloId,
    required this.moduloNome,
    required this.moduloOreTotali,
    required this.edizioneId,
    required this.edizioneNome,
    this.oreAssenzaPersonale,
  });

  factory _$LezioneResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LezioneResponseImplFromJson(json);

  @override
  final int id;

  /// Data lezione in formato YYYY-MM-DD.
  @override
  final String data;
  @override
  @LocalTimeConverter()
  final TimeOfDay orarioInizio;
  @override
  @LocalTimeConverter()
  final TimeOfDay orarioFine;
  @override
  final String argomento;
  @override
  final String? esercizi;
  @override
  final String stato;
  @override
  final int moduloId;
  @override
  final String moduloNome;
  @override
  final int moduloOreTotali;
  @override
  final int edizioneId;
  @override
  final String edizioneNome;

  /// Ore di assenza personali dello studente per questa lezione.
  /// Null per DOCENTE e altri ruoli — presente solo nella risposta di /api/lezioni/mie per STUDENTE.
  @override
  final double? oreAssenzaPersonale;

  @override
  String toString() {
    return 'LezioneResponse(id: $id, data: $data, orarioInizio: $orarioInizio, orarioFine: $orarioFine, argomento: $argomento, esercizi: $esercizi, stato: $stato, moduloId: $moduloId, moduloNome: $moduloNome, moduloOreTotali: $moduloOreTotali, edizioneId: $edizioneId, edizioneNome: $edizioneNome, oreAssenzaPersonale: $oreAssenzaPersonale)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LezioneResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.orarioInizio, orarioInizio) ||
                other.orarioInizio == orarioInizio) &&
            (identical(other.orarioFine, orarioFine) ||
                other.orarioFine == orarioFine) &&
            (identical(other.argomento, argomento) ||
                other.argomento == argomento) &&
            (identical(other.esercizi, esercizi) ||
                other.esercizi == esercizi) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.moduloId, moduloId) ||
                other.moduloId == moduloId) &&
            (identical(other.moduloNome, moduloNome) ||
                other.moduloNome == moduloNome) &&
            (identical(other.moduloOreTotali, moduloOreTotali) ||
                other.moduloOreTotali == moduloOreTotali) &&
            (identical(other.edizioneId, edizioneId) ||
                other.edizioneId == edizioneId) &&
            (identical(other.edizioneNome, edizioneNome) ||
                other.edizioneNome == edizioneNome) &&
            (identical(other.oreAssenzaPersonale, oreAssenzaPersonale) ||
                other.oreAssenzaPersonale == oreAssenzaPersonale));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    data,
    orarioInizio,
    orarioFine,
    argomento,
    esercizi,
    stato,
    moduloId,
    moduloNome,
    moduloOreTotali,
    edizioneId,
    edizioneNome,
    oreAssenzaPersonale,
  );

  /// Create a copy of LezioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LezioneResponseImplCopyWith<_$LezioneResponseImpl> get copyWith =>
      __$$LezioneResponseImplCopyWithImpl<_$LezioneResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LezioneResponseImplToJson(this);
  }
}

abstract class _LezioneResponse implements LezioneResponse {
  const factory _LezioneResponse({
    required final int id,
    required final String data,
    @LocalTimeConverter() required final TimeOfDay orarioInizio,
    @LocalTimeConverter() required final TimeOfDay orarioFine,
    required final String argomento,
    final String? esercizi,
    required final String stato,
    required final int moduloId,
    required final String moduloNome,
    required final int moduloOreTotali,
    required final int edizioneId,
    required final String edizioneNome,
    final double? oreAssenzaPersonale,
  }) = _$LezioneResponseImpl;

  factory _LezioneResponse.fromJson(Map<String, dynamic> json) =
      _$LezioneResponseImpl.fromJson;

  @override
  int get id;

  /// Data lezione in formato YYYY-MM-DD.
  @override
  String get data;
  @override
  @LocalTimeConverter()
  TimeOfDay get orarioInizio;
  @override
  @LocalTimeConverter()
  TimeOfDay get orarioFine;
  @override
  String get argomento;
  @override
  String? get esercizi;
  @override
  String get stato;
  @override
  int get moduloId;
  @override
  String get moduloNome;
  @override
  int get moduloOreTotali;
  @override
  int get edizioneId;
  @override
  String get edizioneNome;

  /// Ore di assenza personali dello studente per questa lezione.
  /// Null per DOCENTE e altri ruoli — presente solo nella risposta di /api/lezioni/mie per STUDENTE.
  @override
  double? get oreAssenzaPersonale;

  /// Create a copy of LezioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LezioneResponseImplCopyWith<_$LezioneResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
