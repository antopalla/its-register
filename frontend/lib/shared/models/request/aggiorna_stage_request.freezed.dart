// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aggiorna_stage_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AggiornaStageRequest _$AggiornaStageRequestFromJson(Map<String, dynamic> json) {
  return _AggiornaStageRequest.fromJson(json);
}

/// @nodoc
mixin _$AggiornaStageRequest {
  /// Data inizio in formato YYYY-MM-DD.
  String get dataInizio => throw _privateConstructorUsedError;

  /// Data fine in formato YYYY-MM-DD (opzionale).
  String? get dataFine => throw _privateConstructorUsedError;
  int? get oreTotali => throw _privateConstructorUsedError;
  int? get tutorAziendaleId => throw _privateConstructorUsedError;

  /// Serializes this AggiornaStageRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AggiornaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AggiornaStageRequestCopyWith<AggiornaStageRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AggiornaStageRequestCopyWith<$Res> {
  factory $AggiornaStageRequestCopyWith(
    AggiornaStageRequest value,
    $Res Function(AggiornaStageRequest) then,
  ) = _$AggiornaStageRequestCopyWithImpl<$Res, AggiornaStageRequest>;
  @useResult
  $Res call({
    String dataInizio,
    String? dataFine,
    int? oreTotali,
    int? tutorAziendaleId,
  });
}

/// @nodoc
class _$AggiornaStageRequestCopyWithImpl<
  $Res,
  $Val extends AggiornaStageRequest
>
    implements $AggiornaStageRequestCopyWith<$Res> {
  _$AggiornaStageRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AggiornaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
    Object? tutorAziendaleId = freezed,
  }) {
    return _then(
      _value.copyWith(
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
            tutorAziendaleId: freezed == tutorAziendaleId
                ? _value.tutorAziendaleId
                : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AggiornaStageRequestImplCopyWith<$Res>
    implements $AggiornaStageRequestCopyWith<$Res> {
  factory _$$AggiornaStageRequestImplCopyWith(
    _$AggiornaStageRequestImpl value,
    $Res Function(_$AggiornaStageRequestImpl) then,
  ) = __$$AggiornaStageRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String dataInizio,
    String? dataFine,
    int? oreTotali,
    int? tutorAziendaleId,
  });
}

/// @nodoc
class __$$AggiornaStageRequestImplCopyWithImpl<$Res>
    extends _$AggiornaStageRequestCopyWithImpl<$Res, _$AggiornaStageRequestImpl>
    implements _$$AggiornaStageRequestImplCopyWith<$Res> {
  __$$AggiornaStageRequestImplCopyWithImpl(
    _$AggiornaStageRequestImpl _value,
    $Res Function(_$AggiornaStageRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AggiornaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
    Object? tutorAziendaleId = freezed,
  }) {
    return _then(
      _$AggiornaStageRequestImpl(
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
        tutorAziendaleId: freezed == tutorAziendaleId
            ? _value.tutorAziendaleId
            : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AggiornaStageRequestImpl implements _AggiornaStageRequest {
  const _$AggiornaStageRequestImpl({
    required this.dataInizio,
    this.dataFine,
    this.oreTotali,
    this.tutorAziendaleId,
  });

  factory _$AggiornaStageRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AggiornaStageRequestImplFromJson(json);

  /// Data inizio in formato YYYY-MM-DD.
  @override
  final String dataInizio;

  /// Data fine in formato YYYY-MM-DD (opzionale).
  @override
  final String? dataFine;
  @override
  final int? oreTotali;
  @override
  final int? tutorAziendaleId;

  @override
  String toString() {
    return 'AggiornaStageRequest(dataInizio: $dataInizio, dataFine: $dataFine, oreTotali: $oreTotali, tutorAziendaleId: $tutorAziendaleId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AggiornaStageRequestImpl &&
            (identical(other.dataInizio, dataInizio) ||
                other.dataInizio == dataInizio) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.oreTotali, oreTotali) ||
                other.oreTotali == oreTotali) &&
            (identical(other.tutorAziendaleId, tutorAziendaleId) ||
                other.tutorAziendaleId == tutorAziendaleId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    dataInizio,
    dataFine,
    oreTotali,
    tutorAziendaleId,
  );

  /// Create a copy of AggiornaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AggiornaStageRequestImplCopyWith<_$AggiornaStageRequestImpl>
  get copyWith =>
      __$$AggiornaStageRequestImplCopyWithImpl<_$AggiornaStageRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AggiornaStageRequestImplToJson(this);
  }
}

abstract class _AggiornaStageRequest implements AggiornaStageRequest {
  const factory _AggiornaStageRequest({
    required final String dataInizio,
    final String? dataFine,
    final int? oreTotali,
    final int? tutorAziendaleId,
  }) = _$AggiornaStageRequestImpl;

  factory _AggiornaStageRequest.fromJson(Map<String, dynamic> json) =
      _$AggiornaStageRequestImpl.fromJson;

  /// Data inizio in formato YYYY-MM-DD.
  @override
  String get dataInizio;

  /// Data fine in formato YYYY-MM-DD (opzionale).
  @override
  String? get dataFine;
  @override
  int? get oreTotali;
  @override
  int? get tutorAziendaleId;

  /// Create a copy of AggiornaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AggiornaStageRequestImplCopyWith<_$AggiornaStageRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
