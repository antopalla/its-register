// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'presenza_stage_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PresenzaStageRequest _$PresenzaStageRequestFromJson(Map<String, dynamic> json) {
  return _PresenzaStageRequest.fromJson(json);
}

/// @nodoc
mixin _$PresenzaStageRequest {
  /// Data in formato YYYY-MM-DD.
  String get data => throw _privateConstructorUsedError;
  bool get presente => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioIngresso => throw _privateConstructorUsedError;
  @NullableLocalTimeConverter()
  TimeOfDay? get orarioUscita => throw _privateConstructorUsedError;
  String? get note => throw _privateConstructorUsedError;

  /// Serializes this PresenzaStageRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PresenzaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PresenzaStageRequestCopyWith<PresenzaStageRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PresenzaStageRequestCopyWith<$Res> {
  factory $PresenzaStageRequestCopyWith(
    PresenzaStageRequest value,
    $Res Function(PresenzaStageRequest) then,
  ) = _$PresenzaStageRequestCopyWithImpl<$Res, PresenzaStageRequest>;
  @useResult
  $Res call({
    String data,
    bool presente,
    @NullableLocalTimeConverter() TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() TimeOfDay? orarioUscita,
    String? note,
  });
}

/// @nodoc
class _$PresenzaStageRequestCopyWithImpl<
  $Res,
  $Val extends PresenzaStageRequest
>
    implements $PresenzaStageRequestCopyWith<$Res> {
  _$PresenzaStageRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PresenzaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? presente = null,
    Object? orarioIngresso = freezed,
    Object? orarioUscita = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _value.copyWith(
            data: null == data
                ? _value.data
                : data // ignore: cast_nullable_to_non_nullable
                      as String,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PresenzaStageRequestImplCopyWith<$Res>
    implements $PresenzaStageRequestCopyWith<$Res> {
  factory _$$PresenzaStageRequestImplCopyWith(
    _$PresenzaStageRequestImpl value,
    $Res Function(_$PresenzaStageRequestImpl) then,
  ) = __$$PresenzaStageRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String data,
    bool presente,
    @NullableLocalTimeConverter() TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() TimeOfDay? orarioUscita,
    String? note,
  });
}

/// @nodoc
class __$$PresenzaStageRequestImplCopyWithImpl<$Res>
    extends _$PresenzaStageRequestCopyWithImpl<$Res, _$PresenzaStageRequestImpl>
    implements _$$PresenzaStageRequestImplCopyWith<$Res> {
  __$$PresenzaStageRequestImplCopyWithImpl(
    _$PresenzaStageRequestImpl _value,
    $Res Function(_$PresenzaStageRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PresenzaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? data = null,
    Object? presente = null,
    Object? orarioIngresso = freezed,
    Object? orarioUscita = freezed,
    Object? note = freezed,
  }) {
    return _then(
      _$PresenzaStageRequestImpl(
        data: null == data
            ? _value.data
            : data // ignore: cast_nullable_to_non_nullable
                  as String,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PresenzaStageRequestImpl implements _PresenzaStageRequest {
  const _$PresenzaStageRequestImpl({
    required this.data,
    required this.presente,
    @NullableLocalTimeConverter() this.orarioIngresso,
    @NullableLocalTimeConverter() this.orarioUscita,
    this.note,
  });

  factory _$PresenzaStageRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PresenzaStageRequestImplFromJson(json);

  /// Data in formato YYYY-MM-DD.
  @override
  final String data;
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
  String toString() {
    return 'PresenzaStageRequest(data: $data, presente: $presente, orarioIngresso: $orarioIngresso, orarioUscita: $orarioUscita, note: $note)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PresenzaStageRequestImpl &&
            (identical(other.data, data) || other.data == data) &&
            (identical(other.presente, presente) ||
                other.presente == presente) &&
            (identical(other.orarioIngresso, orarioIngresso) ||
                other.orarioIngresso == orarioIngresso) &&
            (identical(other.orarioUscita, orarioUscita) ||
                other.orarioUscita == orarioUscita) &&
            (identical(other.note, note) || other.note == note));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    data,
    presente,
    orarioIngresso,
    orarioUscita,
    note,
  );

  /// Create a copy of PresenzaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PresenzaStageRequestImplCopyWith<_$PresenzaStageRequestImpl>
  get copyWith =>
      __$$PresenzaStageRequestImplCopyWithImpl<_$PresenzaStageRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PresenzaStageRequestImplToJson(this);
  }
}

abstract class _PresenzaStageRequest implements PresenzaStageRequest {
  const factory _PresenzaStageRequest({
    required final String data,
    required final bool presente,
    @NullableLocalTimeConverter() final TimeOfDay? orarioIngresso,
    @NullableLocalTimeConverter() final TimeOfDay? orarioUscita,
    final String? note,
  }) = _$PresenzaStageRequestImpl;

  factory _PresenzaStageRequest.fromJson(Map<String, dynamic> json) =
      _$PresenzaStageRequestImpl.fromJson;

  /// Data in formato YYYY-MM-DD.
  @override
  String get data;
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

  /// Create a copy of PresenzaStageRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PresenzaStageRequestImplCopyWith<_$PresenzaStageRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
