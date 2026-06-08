// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presenza_stage_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PresenzaStageResponse _$PresenzaStageResponseFromJson(
  Map<String, dynamic> json,
) {
  return _PresenzaStageResponse.fromJson(json);
}

/// @nodoc
mixin _$PresenzaStageResponse {
  int get id => throw _privateConstructorUsedError;

  /// Data in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;
  bool get firmata => throw _privateConstructorUsedError;
  bool get presente => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioIngresso => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioUscita => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;
  int get stageId => throw _privateConstructorUsedError;

  /// Serializes this PresenzaStageResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PresenzaStageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PresenzaStageResponseCopyWith<PresenzaStageResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PresenzaStageResponseCopyWith<$Res> {
  factory $PresenzaStageResponseCopyWith(
    PresenzaStageResponse value,
    $Res Function(PresenzaStageResponse) then,
  ) = _$PresenzaStageResponseCopyWithImpl<$Res, PresenzaStageResponse>;
  @useResult
  $Res call({
    int id,
    String data,
    bool firmata,
    bool presente,
    @NullableLocalTimeConverter() TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() TimeOfDay? orarioUscita,
    String? note,
    int stageId,
  });
}

/// @nodoc
class _$PresenzaStageResponseCopyWithImpl<
  $Res,
  $Val extends PresenzaStageResponse
>
    implements $PresenzaStageResponseCopyWith<$Res> {
  _$PresenzaStageResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PresenzaStageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? firmata = null,
    Object? presente = null,
    Object? orarioIngresso = freezed,
    Object? orarioUscita = freezed,
    Object? note = freezed,
    Object? stageId = null,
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
            firmata: null == firmata
                ? _value.firmata
                : firmata // ignore: cast_nullable_to_non_nullable
                      as bool,
            presente: null == presente
                ? _value.presente
                : presente // ignore: cast_nullable_to_non_nullable
                      as bool,
            orarioIngresso: freezed == orarioIngresso
                ? _value.orarioIngresso
                : orarioIngresso // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
            orarioUscita: freezed == orarioUscita
                ? _value.orarioUscita
                : orarioUscita // ignore: cast_nullable_to_non_nullable
                      as TimeOfDay?,
            note: freezed == note
                ? _value.note
                : note // ignore: cast_nullable_to_non_nullable
                      as String?,
            stageId: null == stageId
                ? _value.stageId
                : stageId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PresenzaStageResponseImplCopyWith<$Res>
    implements $PresenzaStageResponseCopyWith<$Res> {
  factory _$$PresenzaStageResponseImplCopyWith(
    _$PresenzaStageResponseImpl value,
    $Res Function(_$PresenzaStageResponseImpl) then,
  ) = __$$PresenzaStageResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String data,
    bool firmata,
    bool presente,
    @NullableLocalTimeConverter() TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() TimeOfDay? orarioUscita,
    String? note,
    int stageId,
  });
}

/// @nodoc
class __$$PresenzaStageResponseImplCopyWithImpl<$Res>
    extends
        _$PresenzaStageResponseCopyWithImpl<$Res, _$PresenzaStageResponseImpl>
    implements _$$PresenzaStageResponseImplCopyWith<$Res> {
  __$$PresenzaStageResponseImplCopyWithImpl(
    _$PresenzaStageResponseImpl _value,
    $Res Function(_$PresenzaStageResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PresenzaStageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? data = null,
    Object? firmata = null,
    Object? presente = null,
    Object? orarioIngresso = freezed,
    Object? orarioUscita = freezed,
    Object? note = freezed,
    Object? stageId = null,
  }) {
    return _then(
      _$PresenzaStageResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
        firmata: null == firmata
            ? _value.firmata
            : firmata // ignore: cast_nullable_to_non_nullable
                  as bool,
        presente: null == presente
            ? _value.presente
            : presente // ignore: cast_nullable_to_non_nullable
                  as bool,
        orarioIngresso: freezed == orarioIngresso
            ? _value.orarioIngresso
            : orarioIngresso // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
        orarioUscita: freezed == orarioUscita
            ? _value.orarioUscita
            : orarioUscita // ignore: cast_nullable_to_non_nullable
                  as TimeOfDay?,
        note: freezed == note
            ? _value.note
            : note // ignore: cast_nullable_to_non_nullable
                  as String?,
        stageId: null == stageId
            ? _value.stageId
            : stageId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PresenzaStageResponseImpl implements _PresenzaStageResponse {
  const _$PresenzaStageResponseImpl({
    required this.id,
    required this.data,
    required this.firmata,
    required this.presente,
    @NullableLocalTimeConverter() this.orarioIngresso,
    @NullableLocalTimeConverter() this.orarioUscita,
    this.note,
    required this.stageId,
  });

  factory _$PresenzaStageResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$PresenzaStageResponseImplFromJson(json);

  @override
  final int id;

  /// Data in formato YYYY-MM-DD.
  @override
  final String data;
  @override
  final bool firmata;
  @override
  final bool presente;
  @override
  @NullableLocalTimeConverter()
  final TimeOfDay? orarioIngresso;
  @override
  @NullableLocalTimeConverter()
  final TimeOfDay? orarioUscita;
  @override
  final String? note;
  @override
  final int stageId;

  @override
  String toString() {
    return 'PresenzaStageResponse(id: $id, data: $data, firmata: $firmata, presente: $presente, orarioIngresso: $orarioIngresso, orarioUscita: $orarioUscita, note: $note, stageId: $stageId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PresenzaStageResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.firmata, firmata) || other.firmata == firmata) &&
            (identical(other.presente, presente) ||
                other.presente == presente) &&
            (identical(other.orarioIngresso, orarioIngresso) ||
                other.orarioIngresso == orarioIngresso) &&
            (identical(other.orarioUscita, orarioUscita) ||
                other.orarioUscita == orarioUscita) &&
            (identical(other.note, note) || other.note == note) &&
            (identical(other.stageId, stageId) || other.stageId == stageId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    data,
    firmata,
    presente,
    orarioIngresso,
    orarioUscita,
    note,
    stageId,
  );

  /// Create a copy of PresenzaStageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PresenzaStageResponseImplCopyWith<_$PresenzaStageResponseImpl>
  get copyWith =>
      __$$PresenzaStageResponseImplCopyWithImpl<_$PresenzaStageResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PresenzaStageResponseImplToJson(this);
  }
}

abstract class _PresenzaStageResponse implements PresenzaStageResponse {
  const factory _PresenzaStageResponse({
    required final int id,
    required final String data,
    required final bool firmata,
    required final bool presente,
    @NullableLocalTimeConverter() final TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() final TimeOfDay? orarioUscita,
    final String? note,
    required final int stageId,
  }) = _$PresenzaStageResponseImpl;

  factory _PresenzaStageResponse.fromJson(Map<String, dynamic> json) =
      _$PresenzaStageResponseImpl.fromJson;

  @override
  int get id;

  /// Data in formato YYYY-MM-DD.
  @override
  String get data;
  @override
  bool get firmata;
  @override
  bool get presente;
  @override
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioIngresso;
  @override
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioUscita;
  @override
  String? get note;
  @override
  int get stageId;

  /// Create a copy of PresenzaStageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PresenzaStageResponseImplCopyWith<_$PresenzaStageResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
