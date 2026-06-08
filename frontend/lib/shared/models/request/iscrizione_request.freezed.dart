// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'iscrizione_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

IscrizioneRequest _$IscrizioneRequestFromJson(Map<String, dynamic> json) {
  return _IscrizioneRequest.fromJson(json);
}

/// @nodoc
mixin _$IscrizioneRequest {
  int get studenteId => throw _privateConstructorUsedError;

  /// Serializes this IscrizioneRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of IscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $IscrizioneRequestCopyWith<IscrizioneRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $IscrizioneRequestCopyWith<$Res> {
  factory $IscrizioneRequestCopyWith(
    IscrizioneRequest value,
    $Res Function(IscrizioneRequest) then,
  ) = _$IscrizioneRequestCopyWithImpl<$Res, IscrizioneRequest>;
  @useResult
  $Res call({int studenteId});
}

/// @nodoc
class _$IscrizioneRequestCopyWithImpl<$Res, $Val extends IscrizioneRequest>
    implements $IscrizioneRequestCopyWith<$Res> {
  _$IscrizioneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of IscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? studenteId = null}) {
    return _then(
      _value.copyWith(
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$IscrizioneRequestImplCopyWith<$Res>
    implements $IscrizioneRequestCopyWith<$Res> {
  factory _$$IscrizioneRequestImplCopyWith(
    _$IscrizioneRequestImpl value,
    $Res Function(_$IscrizioneRequestImpl) then,
  ) = __$$IscrizioneRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int studenteId});
}

/// @nodoc
class __$$IscrizioneRequestImplCopyWithImpl<$Res>
    extends _$IscrizioneRequestCopyWithImpl<$Res, _$IscrizioneRequestImpl>
    implements _$$IscrizioneRequestImplCopyWith<$Res> {
  __$$IscrizioneRequestImplCopyWithImpl(
    _$IscrizioneRequestImpl _value,
    $Res Function(_$IscrizioneRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of IscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? studenteId = null}) {
    return _then(
      _$IscrizioneRequestImpl(
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$IscrizioneRequestImpl implements _IscrizioneRequest {
  const _$IscrizioneRequestImpl({required this.studenteId});

  factory _$IscrizioneRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$IscrizioneRequestImplFromJson(json);

  @override
  final int studenteId;

  @override
  String toString() {
    return 'IscrizioneRequest(studenteId: $studenteId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$IscrizioneRequestImpl &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, studenteId);

  /// Create a copy of IscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$IscrizioneRequestImplCopyWith<_$IscrizioneRequestImpl> get copyWith =>
      __$$IscrizioneRequestImplCopyWithImpl<_$IscrizioneRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$IscrizioneRequestImplToJson(this);
  }
}

abstract class _IscrizioneRequest implements IscrizioneRequest {
  const factory _IscrizioneRequest({required final int studenteId}) =
      _$IscrizioneRequestImpl;

  factory _IscrizioneRequest.fromJson(Map<String, dynamic> json) =
      _$IscrizioneRequestImpl.fromJson;

  @override
  int get studenteId;

  /// Create a copy of IscrizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$IscrizioneRequestImplCopyWith<_$IscrizioneRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
