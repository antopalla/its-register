// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'valutazione_aula_preview_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StudenteValutazioneRow _$StudenteValutazioneRowFromJson(
  Map<String, dynamic> json,
) {
  return _StudenteValutazioneRow.fromJson(json);
}

/// @nodoc
mixin _$StudenteValutazioneRow {
  /// Identificativo univoco dello studente.
  int get studenteId => throw _privateConstructorUsedError;

  /// Nome dello studente.
  String get nome => throw _privateConstructorUsedError;

  /// Cognome dello studente.
  String get cognome => throw _privateConstructorUsedError;

  /// Voto in itinere del modulo; null se non ancora inserito.
  double? get votoInItinere => throw _privateConstructorUsedError;

  /// Voto finale del modulo; null se non ancora inserito.
  double? get votoFinale => throw _privateConstructorUsedError;

  /// Percentuale di presenze rispetto alle lezioni COMPLETATA del modulo/edizione.
  double get percentualePresenze => throw _privateConstructorUsedError;

  /// Serializes this StudenteValutazioneRow to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StudenteValutazioneRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StudenteValutazioneRowCopyWith<StudenteValutazioneRow> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StudenteValutazioneRowCopyWith<$Res> {
  factory $StudenteValutazioneRowCopyWith(
    StudenteValutazioneRow value,
    $Res Function(StudenteValutazioneRow) then,
  ) = _$StudenteValutazioneRowCopyWithImpl<$Res, StudenteValutazioneRow>;
  @useResult
  $Res call({
    int studenteId,
    String nome,
    String cognome,
    double? votoInItinere,
    double? votoFinale,
    double percentualePresenze,
  });
}

/// @nodoc
class _$StudenteValutazioneRowCopyWithImpl<
  $Res,
  $Val extends StudenteValutazioneRow
>
    implements $StudenteValutazioneRowCopyWith<$Res> {
  _$StudenteValutazioneRowCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StudenteValutazioneRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? nome = null,
    Object? cognome = null,
    Object? votoInItinere = freezed,
    Object? votoFinale = freezed,
    Object? percentualePresenze = null,
  }) {
    return _then(
      _value.copyWith(
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            nome: null == nome
                ? _value.nome
                : nome // ignore: cast_nullable_to_non_nullable
                      as String,
            cognome: null == cognome
                ? _value.cognome
                : cognome // ignore: cast_nullable_to_non_nullable
                      as String,
            votoInItinere: freezed == votoInItinere
                ? _value.votoInItinere
                : votoInItinere // ignore: cast_nullable_to_non_nullable
                      as double?,
            votoFinale: freezed == votoFinale
                ? _value.votoFinale
                : votoFinale // ignore: cast_nullable_to_non_nullable
                      as double?,
            percentualePresenze: null == percentualePresenze
                ? _value.percentualePresenze
                : percentualePresenze // ignore: cast_nullable_to_non_nullable
                      as double,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StudenteValutazioneRowImplCopyWith<$Res>
    implements $StudenteValutazioneRowCopyWith<$Res> {
  factory _$$StudenteValutazioneRowImplCopyWith(
    _$StudenteValutazioneRowImpl value,
    $Res Function(_$StudenteValutazioneRowImpl) then,
  ) = __$$StudenteValutazioneRowImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studenteId,
    String nome,
    String cognome,
    double? votoInItinere,
    double? votoFinale,
    double percentualePresenze,
  });
}

/// @nodoc
class __$$StudenteValutazioneRowImplCopyWithImpl<$Res>
    extends
        _$StudenteValutazioneRowCopyWithImpl<$Res, _$StudenteValutazioneRowImpl>
    implements _$$StudenteValutazioneRowImplCopyWith<$Res> {
  __$$StudenteValutazioneRowImplCopyWithImpl(
    _$StudenteValutazioneRowImpl _value,
    $Res Function(_$StudenteValutazioneRowImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StudenteValutazioneRow
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? nome = null,
    Object? cognome = null,
    Object? votoInItinere = freezed,
    Object? votoFinale = freezed,
    Object? percentualePresenze = null,
  }) {
    return _then(
      _$StudenteValutazioneRowImpl(
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        cognome: null == cognome
            ? _value.cognome
            : cognome // ignore: cast_nullable_to_non_nullable
                  as String,
        votoInItinere: freezed == votoInItinere
            ? _value.votoInItinere
            : votoInItinere // ignore: cast_nullable_to_non_nullable
                  as double?,
        votoFinale: freezed == votoFinale
            ? _value.votoFinale
            : votoFinale // ignore: cast_nullable_to_non_nullable
                  as double?,
        percentualePresenze: null == percentualePresenze
            ? _value.percentualePresenze
            : percentualePresenze // ignore: cast_nullable_to_non_nullable
                  as double,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StudenteValutazioneRowImpl implements _StudenteValutazioneRow {
  const _$StudenteValutazioneRowImpl({
    required this.studenteId,
    required this.nome,
    required this.cognome,
    this.votoInItinere,
    this.votoFinale,
    required this.percentualePresenze,
  });

  factory _$StudenteValutazioneRowImpl.fromJson(Map<String, dynamic> json) =>
      _$$StudenteValutazioneRowImplFromJson(json);

  /// Identificativo univoco dello studente.
  @override
  final int studenteId;

  /// Nome dello studente.
  @override
  final String nome;

  /// Cognome dello studente.
  @override
  final String cognome;

  /// Voto in itinere del modulo; null se non ancora inserito.
  @override
  final double? votoInItinere;

  /// Voto finale del modulo; null se non ancora inserito.
  @override
  final double? votoFinale;

  /// Percentuale di presenze rispetto alle lezioni COMPLETATA del modulo/edizione.
  @override
  final double percentualePresenze;

  @override
  String toString() {
    return 'StudenteValutazioneRow(studenteId: $studenteId, nome: $nome, cognome: $cognome, votoInItinere: $votoInItinere, votoFinale: $votoFinale, percentualePresenze: $percentualePresenze)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StudenteValutazioneRowImpl &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.votoInItinere, votoInItinere) ||
                other.votoInItinere == votoInItinere) &&
            (identical(other.votoFinale, votoFinale) ||
                other.votoFinale == votoFinale) &&
            (identical(other.percentualePresenze, percentualePresenze) ||
                other.percentualePresenze == percentualePresenze));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studenteId,
    nome,
    cognome,
    votoInItinere,
    votoFinale,
    percentualePresenze,
  );

  /// Create a copy of StudenteValutazioneRow
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StudenteValutazioneRowImplCopyWith<_$StudenteValutazioneRowImpl>
  get copyWith =>
      __$$StudenteValutazioneRowImplCopyWithImpl<_$StudenteValutazioneRowImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StudenteValutazioneRowImplToJson(this);
  }
}

abstract class _StudenteValutazioneRow implements StudenteValutazioneRow {
  const factory _StudenteValutazioneRow({
    required final int studenteId,
    required final String nome,
    required final String cognome,
    final double? votoInItinere,
    final double? votoFinale,
    required final double percentualePresenze,
  }) = _$StudenteValutazioneRowImpl;

  factory _StudenteValutazioneRow.fromJson(Map<String, dynamic> json) =
      _$StudenteValutazioneRowImpl.fromJson;

  /// Identificativo univoco dello studente.
  @override
  int get studenteId;

  /// Nome dello studente.
  @override
  String get nome;

  /// Cognome dello studente.
  @override
  String get cognome;

  /// Voto in itinere del modulo; null se non ancora inserito.
  @override
  double? get votoInItinere;

  /// Voto finale del modulo; null se non ancora inserito.
  @override
  double? get votoFinale;

  /// Percentuale di presenze rispetto alle lezioni COMPLETATA del modulo/edizione.
  @override
  double get percentualePresenze;

  /// Create a copy of StudenteValutazioneRow
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StudenteValutazioneRowImplCopyWith<_$StudenteValutazioneRowImpl>
  get copyWith => throw _privateConstructorUsedError;
}

RiepilogoAula _$RiepilogoAulaFromJson(Map<String, dynamic> json) {
  return _RiepilogoAula.fromJson(json);
}

/// @nodoc
mixin _$RiepilogoAula {
  /// Media dei voti finali della classe; null se nessuno studente ha un voto FINALE.
  double? get mediaVotoFinale => throw _privateConstructorUsedError;

  /// Media delle percentuali di presenza della classe; null se nessuno studente è iscritto ATTIVO.
  double? get mediaPresenze => throw _privateConstructorUsedError;

  /// Serializes this RiepilogoAula to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of RiepilogoAula
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $RiepilogoAulaCopyWith<RiepilogoAula> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $RiepilogoAulaCopyWith<$Res> {
  factory $RiepilogoAulaCopyWith(
    RiepilogoAula value,
    $Res Function(RiepilogoAula) then,
  ) = _$RiepilogoAulaCopyWithImpl<$Res, RiepilogoAula>;
  @useResult
  $Res call({double? mediaVotoFinale, double? mediaPresenze});
}

/// @nodoc
class _$RiepilogoAulaCopyWithImpl<$Res, $Val extends RiepilogoAula>
    implements $RiepilogoAulaCopyWith<$Res> {
  _$RiepilogoAulaCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of RiepilogoAula
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mediaVotoFinale = freezed,
    Object? mediaPresenze = freezed,
  }) {
    return _then(
      _value.copyWith(
            mediaVotoFinale: freezed == mediaVotoFinale
                ? _value.mediaVotoFinale
                : mediaVotoFinale // ignore: cast_nullable_to_non_nullable
                      as double?,
            mediaPresenze: freezed == mediaPresenze
                ? _value.mediaPresenze
                : mediaPresenze // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$RiepilogoAulaImplCopyWith<$Res>
    implements $RiepilogoAulaCopyWith<$Res> {
  factory _$$RiepilogoAulaImplCopyWith(
    _$RiepilogoAulaImpl value,
    $Res Function(_$RiepilogoAulaImpl) then,
  ) = __$$RiepilogoAulaImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({double? mediaVotoFinale, double? mediaPresenze});
}

/// @nodoc
class __$$RiepilogoAulaImplCopyWithImpl<$Res>
    extends _$RiepilogoAulaCopyWithImpl<$Res, _$RiepilogoAulaImpl>
    implements _$$RiepilogoAulaImplCopyWith<$Res> {
  __$$RiepilogoAulaImplCopyWithImpl(
    _$RiepilogoAulaImpl _value,
    $Res Function(_$RiepilogoAulaImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of RiepilogoAula
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? mediaVotoFinale = freezed,
    Object? mediaPresenze = freezed,
  }) {
    return _then(
      _$RiepilogoAulaImpl(
        mediaVotoFinale: freezed == mediaVotoFinale
            ? _value.mediaVotoFinale
            : mediaVotoFinale // ignore: cast_nullable_to_non_nullable
                  as double?,
        mediaPresenze: freezed == mediaPresenze
            ? _value.mediaPresenze
            : mediaPresenze // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$RiepilogoAulaImpl implements _RiepilogoAula {
  const _$RiepilogoAulaImpl({this.mediaVotoFinale, this.mediaPresenze});

  factory _$RiepilogoAulaImpl.fromJson(Map<String, dynamic> json) =>
      _$$RiepilogoAulaImplFromJson(json);

  /// Media dei voti finali della classe; null se nessuno studente ha un voto FINALE.
  @override
  final double? mediaVotoFinale;

  /// Media delle percentuali di presenza della classe; null se nessuno studente è iscritto ATTIVO.
  @override
  final double? mediaPresenze;

  @override
  String toString() {
    return 'RiepilogoAula(mediaVotoFinale: $mediaVotoFinale, mediaPresenze: $mediaPresenze)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$RiepilogoAulaImpl &&
            (identical(other.mediaVotoFinale, mediaVotoFinale) ||
                other.mediaVotoFinale == mediaVotoFinale) &&
            (identical(other.mediaPresenze, mediaPresenze) ||
                other.mediaPresenze == mediaPresenze));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, mediaVotoFinale, mediaPresenze);

  /// Create a copy of RiepilogoAula
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$RiepilogoAulaImplCopyWith<_$RiepilogoAulaImpl> get copyWith =>
      __$$RiepilogoAulaImplCopyWithImpl<_$RiepilogoAulaImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$RiepilogoAulaImplToJson(this);
  }
}

abstract class _RiepilogoAula implements RiepilogoAula {
  const factory _RiepilogoAula({
    final double? mediaVotoFinale,
    final double? mediaPresenze,
  }) = _$RiepilogoAulaImpl;

  factory _RiepilogoAula.fromJson(Map<String, dynamic> json) =
      _$RiepilogoAulaImpl.fromJson;

  /// Media dei voti finali della classe; null se nessuno studente ha un voto FINALE.
  @override
  double? get mediaVotoFinale;

  /// Media delle percentuali di presenza della classe; null se nessuno studente è iscritto ATTIVO.
  @override
  double? get mediaPresenze;

  /// Create a copy of RiepilogoAula
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$RiepilogoAulaImplCopyWith<_$RiepilogoAulaImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

ValutazioneAulaPreviewResponse _$ValutazioneAulaPreviewResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ValutazioneAulaPreviewResponse.fromJson(json);
}

/// @nodoc
mixin _$ValutazioneAulaPreviewResponse {
  /// Lista delle righe per ogni studente iscritto ATTIVO nell'edizione.
  List<StudenteValutazioneRow> get rows => throw _privateConstructorUsedError;

  /// Riepilogo aggregato con le medie di classe.
  RiepilogoAula get riepilogo => throw _privateConstructorUsedError;

  /// Serializes this ValutazioneAulaPreviewResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ValutazioneAulaPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ValutazioneAulaPreviewResponseCopyWith<ValutazioneAulaPreviewResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ValutazioneAulaPreviewResponseCopyWith<$Res> {
  factory $ValutazioneAulaPreviewResponseCopyWith(
    ValutazioneAulaPreviewResponse value,
    $Res Function(ValutazioneAulaPreviewResponse) then,
  ) =
      _$ValutazioneAulaPreviewResponseCopyWithImpl<
        $Res,
        ValutazioneAulaPreviewResponse
      >;
  @useResult
  $Res call({List<StudenteValutazioneRow> rows, RiepilogoAula riepilogo});

  $RiepilogoAulaCopyWith<$Res> get riepilogo;
}

/// @nodoc
class _$ValutazioneAulaPreviewResponseCopyWithImpl<
  $Res,
  $Val extends ValutazioneAulaPreviewResponse
>
    implements $ValutazioneAulaPreviewResponseCopyWith<$Res> {
  _$ValutazioneAulaPreviewResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ValutazioneAulaPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rows = null, Object? riepilogo = null}) {
    return _then(
      _value.copyWith(
            rows: null == rows
                ? _value.rows
                : rows // ignore: cast_nullable_to_non_nullable
                      as List<StudenteValutazioneRow>,
            riepilogo: null == riepilogo
                ? _value.riepilogo
                : riepilogo // ignore: cast_nullable_to_non_nullable
                      as RiepilogoAula,
          )
          as $Val,
    );
  }

  /// Create a copy of ValutazioneAulaPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @pragma('vm:prefer-inline')
  $RiepilogoAulaCopyWith<$Res> get riepilogo {
    return $RiepilogoAulaCopyWith<$Res>(_value.riepilogo, (value) {
      return _then(_value.copyWith(riepilogo: value) as $Val);
    });
  }
}

/// @nodoc
abstract class _$$ValutazioneAulaPreviewResponseImplCopyWith<$Res>
    implements $ValutazioneAulaPreviewResponseCopyWith<$Res> {
  factory _$$ValutazioneAulaPreviewResponseImplCopyWith(
    _$ValutazioneAulaPreviewResponseImpl value,
    $Res Function(_$ValutazioneAulaPreviewResponseImpl) then,
  ) = __$$ValutazioneAulaPreviewResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<StudenteValutazioneRow> rows, RiepilogoAula riepilogo});

  @override
  $RiepilogoAulaCopyWith<$Res> get riepilogo;
}

/// @nodoc
class __$$ValutazioneAulaPreviewResponseImplCopyWithImpl<$Res>
    extends
        _$ValutazioneAulaPreviewResponseCopyWithImpl<
          $Res,
          _$ValutazioneAulaPreviewResponseImpl
        >
    implements _$$ValutazioneAulaPreviewResponseImplCopyWith<$Res> {
  __$$ValutazioneAulaPreviewResponseImplCopyWithImpl(
    _$ValutazioneAulaPreviewResponseImpl _value,
    $Res Function(_$ValutazioneAulaPreviewResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ValutazioneAulaPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? rows = null, Object? riepilogo = null}) {
    return _then(
      _$ValutazioneAulaPreviewResponseImpl(
        rows: null == rows
            ? _value._rows
            : rows // ignore: cast_nullable_to_non_nullable
                  as List<StudenteValutazioneRow>,
        riepilogo: null == riepilogo
            ? _value.riepilogo
            : riepilogo // ignore: cast_nullable_to_non_nullable
                  as RiepilogoAula,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ValutazioneAulaPreviewResponseImpl
    implements _ValutazioneAulaPreviewResponse {
  const _$ValutazioneAulaPreviewResponseImpl({
    required final List<StudenteValutazioneRow> rows,
    required this.riepilogo,
  }) : _rows = rows;

  factory _$ValutazioneAulaPreviewResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$ValutazioneAulaPreviewResponseImplFromJson(json);

  /// Lista delle righe per ogni studente iscritto ATTIVO nell'edizione.
  final List<StudenteValutazioneRow> _rows;

  /// Lista delle righe per ogni studente iscritto ATTIVO nell'edizione.
  @override
  List<StudenteValutazioneRow> get rows {
    if (_rows is EqualUnmodifiableListView) return _rows;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_rows);
  }

  /// Riepilogo aggregato con le medie di classe.
  @override
  final RiepilogoAula riepilogo;

  @override
  String toString() {
    return 'ValutazioneAulaPreviewResponse(rows: $rows, riepilogo: $riepilogo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ValutazioneAulaPreviewResponseImpl &&
            const DeepCollectionEquality().equals(other._rows, _rows) &&
            (identical(other.riepilogo, riepilogo) ||
                other.riepilogo == riepilogo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    const DeepCollectionEquality().hash(_rows),
    riepilogo,
  );

  /// Create a copy of ValutazioneAulaPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ValutazioneAulaPreviewResponseImplCopyWith<
    _$ValutazioneAulaPreviewResponseImpl
  >
  get copyWith =>
      __$$ValutazioneAulaPreviewResponseImplCopyWithImpl<
        _$ValutazioneAulaPreviewResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ValutazioneAulaPreviewResponseImplToJson(this);
  }
}

abstract class _ValutazioneAulaPreviewResponse
    implements ValutazioneAulaPreviewResponse {
  const factory _ValutazioneAulaPreviewResponse({
    required final List<StudenteValutazioneRow> rows,
    required final RiepilogoAula riepilogo,
  }) = _$ValutazioneAulaPreviewResponseImpl;

  factory _ValutazioneAulaPreviewResponse.fromJson(Map<String, dynamic> json) =
      _$ValutazioneAulaPreviewResponseImpl.fromJson;

  /// Lista delle righe per ogni studente iscritto ATTIVO nell'edizione.
  @override
  List<StudenteValutazioneRow> get rows;

  /// Riepilogo aggregato con le medie di classe.
  @override
  RiepilogoAula get riepilogo;

  /// Create a copy of ValutazioneAulaPreviewResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ValutazioneAulaPreviewResponseImplCopyWith<
    _$ValutazioneAulaPreviewResponseImpl
  >
  get copyWith => throw _privateConstructorUsedError;
}
