// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stage_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StageResponse _$StageResponseFromJson(Map<String, dynamic> json) {
  return _StageResponse.fromJson(json);
}

/// @nodoc
mixin _$StageResponse {
  int get id => throw _privateConstructorUsedError;

  /// Data inizio in formato YYYY-MM-DD.
  String get dataInizio => throw _privateConstructorUsedError;

  /// Data fine in formato YYYY-MM-DD (null se ancora in corso).
  String? get dataFine => throw _privateConstructorUsedError;
  int? get oreTotali => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  int get studenteId => throw _privateConstructorUsedError;
  String get studenteNome => throw _privateConstructorUsedError;
  String get studenteCognome => throw _privateConstructorUsedError;
  int get aziendaId => throw _privateConstructorUsedError;
  String get aziendaNome => throw _privateConstructorUsedError;
  int? get tutorAziendaleId => throw _privateConstructorUsedError;
  String? get tutorAziendaleNome => throw _privateConstructorUsedError;
  int? get oreEffettuate => throw _privateConstructorUsedError;

  /// Serializes this StageResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StageResponseCopyWith<StageResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StageResponseCopyWith<$Res> {
  factory $StageResponseCopyWith(
    StageResponse value,
    $Res Function(StageResponse) then,
  ) = _$StageResponseCopyWithImpl<$Res, StageResponse>;
  @useResult
  $Res call({
    int id,
    String dataInizio,
    String? dataFine,
    int? oreTotali,
    String stato,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int aziendaId,
    String aziendaNome,
    int? tutorAziendaleId,
    String? tutorAziendaleNome,
    int? oreEffettuate,
  });
}

/// @nodoc
class _$StageResponseCopyWithImpl<$Res, $Val extends StageResponse>
    implements $StageResponseCopyWith<$Res> {
  _$StageResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
    Object? stato = null,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? aziendaId = null,
    Object? aziendaNome = null,
    Object? tutorAziendaleId = freezed,
    Object? tutorAziendaleNome = freezed,
    Object? oreEffettuate = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            dataInizio: null == dataInizio
                ? _value.dataInizio
                : dataInizio // ignore: cast_nullable_to_non_nullable
                      as String,
            dataFine: freezed == dataFine
                ? _value.dataFine
                : dataFine // ignore: cast_nullable_to_non_nullable
                      as String?,
            oreTotali: freezed == oreTotali
                ? _value.oreTotali
                : oreTotali // ignore: cast_nullable_to_non_nullable
                      as int?,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            studenteNome: null == studenteNome
                ? _value.studenteNome
                : studenteNome // ignore: cast_nullable_to_non_nullable
                      as String,
            studenteCognome: null == studenteCognome
                ? _value.studenteCognome
                : studenteCognome // ignore: cast_nullable_to_non_nullable
                      as String,
            aziendaId: null == aziendaId
                ? _value.aziendaId
                : aziendaId // ignore: cast_nullable_to_non_nullable
                      as int,
            aziendaNome: null == aziendaNome
                ? _value.aziendaNome
                : aziendaNome // ignore: cast_nullable_to_non_nullable
                      as String,
            tutorAziendaleId: freezed == tutorAziendaleId
                ? _value.tutorAziendaleId
                : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                      as int?,
            tutorAziendaleNome: freezed == tutorAziendaleNome
                ? _value.tutorAziendaleNome
                : tutorAziendaleNome // ignore: cast_nullable_to_non_nullable
                      as String?,
            oreEffettuate: freezed == oreEffettuate
                ? _value.oreEffettuate
                : oreEffettuate // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StageResponseImplCopyWith<$Res>
    implements $StageResponseCopyWith<$Res> {
  factory _$$StageResponseImplCopyWith(
    _$StageResponseImpl value,
    $Res Function(_$StageResponseImpl) then,
  ) = __$$StageResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String dataInizio,
    String? dataFine,
    int? oreTotali,
    String stato,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int aziendaId,
    String aziendaNome,
    int? tutorAziendaleId,
    String? tutorAziendaleNome,
    int? oreEffettuate,
  });
}

/// @nodoc
class __$$StageResponseImplCopyWithImpl<$Res>
    extends _$StageResponseCopyWithImpl<$Res, _$StageResponseImpl>
    implements _$$StageResponseImplCopyWith<$Res> {
  __$$StageResponseImplCopyWithImpl(
    _$StageResponseImpl _value,
    $Res Function(_$StageResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
    Object? stato = null,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? aziendaId = null,
    Object? aziendaNome = null,
    Object? tutorAziendaleId = freezed,
    Object? tutorAziendaleNome = freezed,
    Object? oreEffettuate = freezed,
  }) {
    return _then(
      _$StageResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        dataInizio: null == dataInizio
            ? _value.dataInizio
            : dataInizio // ignore: cast_nullable_to_non_nullable
                  as String,
        dataFine: freezed == dataFine
            ? _value.dataFine
            : dataFine // ignore: cast_nullable_to_non_nullable
                  as String?,
        oreTotali: freezed == oreTotali
            ? _value.oreTotali
            : oreTotali // ignore: cast_nullable_to_non_nullable
                  as int?,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        studenteNome: null == studenteNome
            ? _value.studenteNome
            : studenteNome // ignore: cast_nullable_to_non_nullable
                  as String,
        studenteCognome: null == studenteCognome
            ? _value.studenteCognome
            : studenteCognome // ignore: cast_nullable_to_non_nullable
                  as String,
        aziendaId: null == aziendaId
            ? _value.aziendaId
            : aziendaId // ignore: cast_nullable_to_non_nullable
                  as int,
        aziendaNome: null == aziendaNome
            ? _value.aziendaNome
            : aziendaNome // ignore: cast_nullable_to_non_nullable
                  as String,
        tutorAziendaleId: freezed == tutorAziendaleId
            ? _value.tutorAziendaleId
            : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                  as int?,
        tutorAziendaleNome: freezed == tutorAziendaleNome
            ? _value.tutorAziendaleNome
            : tutorAziendaleNome // ignore: cast_nullable_to_non_nullable
                  as String?,
        oreEffettuate: freezed == oreEffettuate
            ? _value.oreEffettuate
            : oreEffettuate // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StageResponseImpl implements _StageResponse {
  const _$StageResponseImpl({
    required this.id,
    required this.dataInizio,
    this.dataFine,
    this.oreTotali,
    required this.stato,
    required this.studenteId,
    required this.studenteNome,
    required this.studenteCognome,
    required this.aziendaId,
    required this.aziendaNome,
    this.tutorAziendaleId,
    this.tutorAziendaleNome,
    this.oreEffettuate,
  });

  factory _$StageResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StageResponseImplFromJson(json);

  @override
  final int id;

  /// Data inizio in formato YYYY-MM-DD.
  @override
  final String dataInizio;

  /// Data fine in formato YYYY-MM-DD (null se ancora in corso).
  @override
  final String? dataFine;
  @override
  final int? oreTotali;
  @override
  final String stato;
  @override
  final int studenteId;
  @override
  final String studenteNome;
  @override
  final String studenteCognome;
  @override
  final int aziendaId;
  @override
  final String aziendaNome;
  @override
  final int? tutorAziendaleId;
  @override
  final String? tutorAziendaleNome;
  @override
  final int? oreEffettuate;

  @override
  String toString() {
    return 'StageResponse(id: $id, dataInizio: $dataInizio, dataFine: $dataFine, oreTotali: $oreTotali, stato: $stato, studenteId: $studenteId, studenteNome: $studenteNome, studenteCognome: $studenteCognome, aziendaId: $aziendaId, aziendaNome: $aziendaNome, tutorAziendaleId: $tutorAziendaleId, tutorAziendaleNome: $tutorAziendaleNome, oreEffettuate: $oreEffettuate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StageResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.dataInizio, dataInizio) ||
                other.dataInizio == dataInizio) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.oreTotali, oreTotali) ||
                other.oreTotali == oreTotali) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.studenteNome, studenteNome) ||
                other.studenteNome == studenteNome) &&
            (identical(other.studenteCognome, studenteCognome) ||
                other.studenteCognome == studenteCognome) &&
            (identical(other.aziendaId, aziendaId) ||
                other.aziendaId == aziendaId) &&
            (identical(other.aziendaNome, aziendaNome) ||
                other.aziendaNome == aziendaNome) &&
            (identical(other.tutorAziendaleId, tutorAziendaleId) ||
                other.tutorAziendaleId == tutorAziendaleId) &&
            (identical(other.tutorAziendaleNome, tutorAziendaleNome) ||
                other.tutorAziendaleNome == tutorAziendaleNome) &&
            (identical(other.oreEffettuate, oreEffettuate) ||
                other.oreEffettuate == oreEffettuate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    dataInizio,
    dataFine,
    oreTotali,
    stato,
    studenteId,
    studenteNome,
    studenteCognome,
    aziendaId,
    aziendaNome,
    tutorAziendaleId,
    tutorAziendaleNome,
    oreEffettuate,
  );

  /// Create a copy of StageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StageResponseImplCopyWith<_$StageResponseImpl> get copyWith =>
      __$$StageResponseImplCopyWithImpl<_$StageResponseImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StageResponseImplToJson(this);
  }
}

abstract class _StageResponse implements StageResponse {
  const factory _StageResponse({
    required final int id,
    required final String dataInizio,
    final String? dataFine,
    final int? oreTotali,
    required final String stato,
    required final int studenteId,
    required final String studenteNome,
    required final String studenteCognome,
    required final int aziendaId,
    required final String aziendaNome,
    final int? tutorAziendaleId,
    final String? tutorAziendaleNome,
    final int? oreEffettuate,
  }) = _$StageResponseImpl;

  factory _StageResponse.fromJson(Map<String, dynamic> json) =
      _$StageResponseImpl.fromJson;

  @override
  int get id;

  /// Data inizio in formato YYYY-MM-DD.
  @override
  String get dataInizio;

  /// Data fine in formato YYYY-MM-DD (null se ancora in corso).
  @override
  String? get dataFine;
  @override
  int? get oreTotali;
  @override
  String get stato;
  @override
  int get studenteId;
  @override
  String get studenteNome;
  @override
  String get studenteCognome;
  @override
  int get aziendaId;
  @override
  String get aziendaNome;
  @override
  int? get tutorAziendaleId;
  @override
  String? get tutorAziendaleNome;
  @override
  int? get oreEffettuate;

  /// Create a copy of StageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StageResponseImplCopyWith<_$StageResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
