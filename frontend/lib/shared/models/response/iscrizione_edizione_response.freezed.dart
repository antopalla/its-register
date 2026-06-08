// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'iscrizione_edizione_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

IscrizioneEdizioneResponse _$IscrizioneEdizioneResponseFromJson(
  Map<String, dynamic> json,
) {
  return _IscrizioneEdizioneResponse.fromJson(json);
}

/// @nodoc
mixin _$IscrizioneEdizioneResponse {
  int get id => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;

  /// Data iscrizione in formato YYYY-MM-DD.
  String get dataIscrizione => throw _privateConstructorUsedError;

  /// Data fine in formato YYYY-MM-DD (null se ancora attiva).
  String? get dataFine => throw _privateConstructorUsedError;
  String? get motivoFine => throw _privateConstructorUsedError;
  int get studenteId => throw _privateConstructorUsedError;
  String get studenteNome => throw _privateConstructorUsedError;
  String get studenteCognome => throw _privateConstructorUsedError;
  int get edizioneId => throw _privateConstructorUsedError;
  String get edizioneNome => throw _privateConstructorUsedError;

  /// Serializes this IscrizioneEdizioneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IscrizioneEdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IscrizioneEdizioneResponseCopyWith<IscrizioneEdizioneResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IscrizioneEdizioneResponseCopyWith<$Res> {
  factory $IscrizioneEdizioneResponseCopyWith(
    IscrizioneEdizioneResponse value,
    $Res Function(IscrizioneEdizioneResponse) then,
  ) =
      _$IscrizioneEdizioneResponseCopyWithImpl<
        $Res,
        IscrizioneEdizioneResponse
      >;
  @useResult
  $Res call({
    int id,
    String stato,
    String dataIscrizione,
    String? dataFine,
    String? motivoFine,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int edizioneId,
    String edizioneNome,
  });
}

/// @nodoc
class _$IscrizioneEdizioneResponseCopyWithImpl<
  $Res,
  $Val extends IscrizioneEdizioneResponse
>
    implements $IscrizioneEdizioneResponseCopyWith<$Res> {
  _$IscrizioneEdizioneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IscrizioneEdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stato = null,
    Object? dataIscrizione = null,
    Object? dataFine = freezed,
    Object? motivoFine = freezed,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? edizioneId = null,
    Object? edizioneNome = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            dataIscrizione: null == dataIscrizione
                ? _value.dataIscrizione
                : dataIscrizione // ignore: cast_nullable_to_non_nullable
                      as String,
            dataFine: freezed == dataFine
                ? _value.dataFine
                : dataFine // ignore: cast_nullable_to_non_nullable
                      as String?,
            motivoFine: freezed == motivoFine
                ? _value.motivoFine
                : motivoFine // ignore: cast_nullable_to_non_nullable
                      as String?,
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
            edizioneId: null == edizioneId
                ? _value.edizioneId
                : edizioneId // ignore: cast_nullable_to_non_nullable
                      as int,
            edizioneNome: null == edizioneNome
                ? _value.edizioneNome
                : edizioneNome // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IscrizioneEdizioneResponseImplCopyWith<$Res>
    implements $IscrizioneEdizioneResponseCopyWith<$Res> {
  factory _$$IscrizioneEdizioneResponseImplCopyWith(
    _$IscrizioneEdizioneResponseImpl value,
    $Res Function(_$IscrizioneEdizioneResponseImpl) then,
  ) = __$$IscrizioneEdizioneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String stato,
    String dataIscrizione,
    String? dataFine,
    String? motivoFine,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int edizioneId,
    String edizioneNome,
  });
}

/// @nodoc
class __$$IscrizioneEdizioneResponseImplCopyWithImpl<$Res>
    extends
        _$IscrizioneEdizioneResponseCopyWithImpl<
          $Res,
          _$IscrizioneEdizioneResponseImpl
        >
    implements _$$IscrizioneEdizioneResponseImplCopyWith<$Res> {
  __$$IscrizioneEdizioneResponseImplCopyWithImpl(
    _$IscrizioneEdizioneResponseImpl _value,
    $Res Function(_$IscrizioneEdizioneResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IscrizioneEdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stato = null,
    Object? dataIscrizione = null,
    Object? dataFine = freezed,
    Object? motivoFine = freezed,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? edizioneId = null,
    Object? edizioneNome = null,
  }) {
    return _then(
      _$IscrizioneEdizioneResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        dataIscrizione: null == dataIscrizione
            ? _value.dataIscrizione
            : dataIscrizione // ignore: cast_nullable_to_non_nullable
                  as String,
        dataFine: freezed == dataFine
            ? _value.dataFine
            : dataFine // ignore: cast_nullable_to_non_nullable
                  as String?,
        motivoFine: freezed == motivoFine
            ? _value.motivoFine
            : motivoFine // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        edizioneId: null == edizioneId
            ? _value.edizioneId
            : edizioneId // ignore: cast_nullable_to_non_nullable
                  as int,
        edizioneNome: null == edizioneNome
            ? _value.edizioneNome
            : edizioneNome // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IscrizioneEdizioneResponseImpl implements _IscrizioneEdizioneResponse {
  const _$IscrizioneEdizioneResponseImpl({
    required this.id,
    required this.stato,
    required this.dataIscrizione,
    this.dataFine,
    this.motivoFine,
    required this.studenteId,
    required this.studenteNome,
    required this.studenteCognome,
    required this.edizioneId,
    required this.edizioneNome,
  });

  factory _$IscrizioneEdizioneResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$IscrizioneEdizioneResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String stato;

  /// Data iscrizione in formato YYYY-MM-DD.
  @override
  final String dataIscrizione;

  /// Data fine in formato YYYY-MM-DD (null se ancora attiva).
  @override
  final String? dataFine;
  @override
  final String? motivoFine;
  @override
  final int studenteId;
  @override
  final String studenteNome;
  @override
  final String studenteCognome;
  @override
  final int edizioneId;
  @override
  final String edizioneNome;

  @override
  String toString() {
    return 'IscrizioneEdizioneResponse(id: $id, stato: $stato, dataIscrizione: $dataIscrizione, dataFine: $dataFine, motivoFine: $motivoFine, studenteId: $studenteId, studenteNome: $studenteNome, studenteCognome: $studenteCognome, edizioneId: $edizioneId, edizioneNome: $edizioneNome)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IscrizioneEdizioneResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.dataIscrizione, dataIscrizione) ||
                other.dataIscrizione == dataIscrizione) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.motivoFine, motivoFine) ||
                other.motivoFine == motivoFine) &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.studenteNome, studenteNome) ||
                other.studenteNome == studenteNome) &&
            (identical(other.studenteCognome, studenteCognome) ||
                other.studenteCognome == studenteCognome) &&
            (identical(other.edizioneId, edizioneId) ||
                other.edizioneId == edizioneId) &&
            (identical(other.edizioneNome, edizioneNome) ||
                other.edizioneNome == edizioneNome));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    stato,
    dataIscrizione,
    dataFine,
    motivoFine,
    studenteId,
    studenteNome,
    studenteCognome,
    edizioneId,
    edizioneNome,
  );

  /// Create a copy of IscrizioneEdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IscrizioneEdizioneResponseImplCopyWith<_$IscrizioneEdizioneResponseImpl>
  get copyWith =>
      __$$IscrizioneEdizioneResponseImplCopyWithImpl<
        _$IscrizioneEdizioneResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$IscrizioneEdizioneResponseImplToJson(this);
  }
}

abstract class _IscrizioneEdizioneResponse
    implements IscrizioneEdizioneResponse {
  const factory _IscrizioneEdizioneResponse({
    required final int id,
    required final String stato,
    required final String dataIscrizione,
    final String? dataFine,
    final String? motivoFine,
    required final int studenteId,
    required final String studenteNome,
    required final String studenteCognome,
    required final int edizioneId,
    required final String edizioneNome,
  }) = _$IscrizioneEdizioneResponseImpl;

  factory _IscrizioneEdizioneResponse.fromJson(Map<String, dynamic> json) =
      _$IscrizioneEdizioneResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get stato;

  /// Data iscrizione in formato YYYY-MM-DD.
  @override
  String get dataIscrizione;

  /// Data fine in formato YYYY-MM-DD (null se ancora attiva).
  @override
  String? get dataFine;
  @override
  String? get motivoFine;
  @override
  int get studenteId;
  @override
  String get studenteNome;
  @override
  String get studenteCognome;
  @override
  int get edizioneId;
  @override
  String get edizioneNome;

  /// Create a copy of IscrizioneEdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IscrizioneEdizioneResponseImplCopyWith<_$IscrizioneEdizioneResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
