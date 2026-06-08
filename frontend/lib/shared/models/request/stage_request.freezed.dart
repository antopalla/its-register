// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stage_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StageRequest _$StageRequestFromJson(Map<String, dynamic> json) {
  return _StageRequest.fromJson(json);
}

/// @nodoc
mixin _$StageRequest {
  int get studenteId => throw _privateConstructorUsedError;
  int get aziendaId => throw _privateConstructorUsedError;
  int? get tutorAziendaleId => throw _privateConstructorUsedError;

  /// Data inizio in formato YYYY-MM-DD.
  String get dataInizio => throw _privateConstructorUsedError;

  /// Data fine in formato YYYY-MM-DD (opzionale all'avvio).
  String? get dataFine => throw _privateConstructorUsedError;
  int? get oreTotali => throw _privateConstructorUsedError;

  /// Serializes this StageRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StageRequestCopyWith<StageRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StageRequestCopyWith<$Res> {
  factory $StageRequestCopyWith(
    StageRequest value,
    $Res Function(StageRequest) then,
  ) = _$StageRequestCopyWithImpl<$Res, StageRequest>;
  @useResult
  $Res call({
    int studenteId,
    int aziendaId,
    int? tutorAziendaleId,
    String dataInizio,
    String? dataFine,
    int? oreTotali,
  });
}

/// @nodoc
class _$StageRequestCopyWithImpl<$Res, $Val extends StageRequest>
    implements $StageRequestCopyWith<$Res> {
  _$StageRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? aziendaId = null,
    Object? tutorAziendaleId = freezed,
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
  }) {
    return _then(
      _value.copyWith(
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            aziendaId: null == aziendaId
                ? _value.aziendaId
                : aziendaId // ignore: cast_nullable_to_non_nullable
                      as int,
            tutorAziendaleId: freezed == tutorAziendaleId
                ? _value.tutorAziendaleId
                : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                      as int?,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StageRequestImplCopyWith<$Res>
    implements $StageRequestCopyWith<$Res> {
  factory _$$StageRequestImplCopyWith(
    _$StageRequestImpl value,
    $Res Function(_$StageRequestImpl) then,
  ) = __$$StageRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int studenteId,
    int aziendaId,
    int? tutorAziendaleId,
    String dataInizio,
    String? dataFine,
    int? oreTotali,
  });
}

/// @nodoc
class __$$StageRequestImplCopyWithImpl<$Res>
    extends _$StageRequestCopyWithImpl<$Res, _$StageRequestImpl>
    implements _$$StageRequestImplCopyWith<$Res> {
  __$$StageRequestImplCopyWithImpl(
    _$StageRequestImpl _value,
    $Res Function(_$StageRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? studenteId = null,
    Object? aziendaId = null,
    Object? tutorAziendaleId = freezed,
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
  }) {
    return _then(
      _$StageRequestImpl(
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        aziendaId: null == aziendaId
            ? _value.aziendaId
            : aziendaId // ignore: cast_nullable_to_non_nullable
                  as int,
        tutorAziendaleId: freezed == tutorAziendaleId
            ? _value.tutorAziendaleId
            : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                  as int?,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StageRequestImpl implements _StageRequest {
  const _$StageRequestImpl({
    required this.studenteId,
    required this.aziendaId,
    this.tutorAziendaleId,
    required this.dataInizio,
    this.dataFine,
    this.oreTotali,
  });

  factory _$StageRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$StageRequestImplFromJson(json);

  @override
  final int studenteId;
  @override
  final int aziendaId;
  @override
  final int? tutorAziendaleId;

  /// Data inizio in formato YYYY-MM-DD.
  @override
  final String dataInizio;

  /// Data fine in formato YYYY-MM-DD (opzionale all'avvio).
  @override
  final String? dataFine;
  @override
  final int? oreTotali;

  @override
  String toString() {
    return 'StageRequest(studenteId: $studenteId, aziendaId: $aziendaId, tutorAziendaleId: $tutorAziendaleId, dataInizio: $dataInizio, dataFine: $dataFine, oreTotali: $oreTotali)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StageRequestImpl &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.aziendaId, aziendaId) ||
                other.aziendaId == aziendaId) &&
            (identical(other.tutorAziendaleId, tutorAziendaleId) ||
                other.tutorAziendaleId == tutorAziendaleId) &&
            (identical(other.dataInizio, dataInizio) ||
                other.dataInizio == dataInizio) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.oreTotali, oreTotali) ||
                other.oreTotali == oreTotali));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    studenteId,
    aziendaId,
    tutorAziendaleId,
    dataInizio,
    dataFine,
    oreTotali,
  );

  /// Create a copy of StageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StageRequestImplCopyWith<_$StageRequestImpl> get copyWith =>
      __$$StageRequestImplCopyWithImpl<_$StageRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StageRequestImplToJson(this);
  }
}

abstract class _StageRequest implements StageRequest {
  const factory _StageRequest({
    required final int studenteId,
    required final int aziendaId,
    final int? tutorAziendaleId,
    required final String dataInizio,
    final String? dataFine,
    final int? oreTotali,
  }) = _$StageRequestImpl;

  factory _StageRequest.fromJson(Map<String, dynamic> json) =
      _$StageRequestImpl.fromJson;

  @override
  int get studenteId;
  @override
  int get aziendaId;
  @override
  int? get tutorAziendaleId;

  /// Data inizio in formato YYYY-MM-DD.
  @override
  String get dataInizio;

  /// Data fine in formato YYYY-MM-DD (opzionale all'avvio).
  @override
  String? get dataFine;
  @override
  int? get oreTotali;

  /// Create a copy of StageRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StageRequestImplCopyWith<_$StageRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
