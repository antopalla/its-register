// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'primo_accesso_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PrimoAccessoRequest _$PrimoAccessoRequestFromJson(Map<String, dynamic> json) {
  return _PrimoAccessoRequest.fromJson(json);
}

/// @nodoc
mixin _$PrimoAccessoRequest {
  String get nuovaPassword => throw _privateConstructorUsedError;
  String get confermaPassword => throw _privateConstructorUsedError;

  /// Serializes this PrimoAccessoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PrimoAccessoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PrimoAccessoRequestCopyWith<PrimoAccessoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PrimoAccessoRequestCopyWith<$Res> {
  factory $PrimoAccessoRequestCopyWith(
    PrimoAccessoRequest value,
    $Res Function(PrimoAccessoRequest) then,
  ) = _$PrimoAccessoRequestCopyWithImpl<$Res, PrimoAccessoRequest>;
  @useResult
  $Res call({String nuovaPassword, String confermaPassword});
}

/// @nodoc
class _$PrimoAccessoRequestCopyWithImpl<$Res, $Val extends PrimoAccessoRequest>
    implements $PrimoAccessoRequestCopyWith<$Res> {
  _$PrimoAccessoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PrimoAccessoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? nuovaPassword = null, Object? confermaPassword = null}) {
    return _then(
      _value.copyWith(
            nuovaPassword: null == nuovaPassword
                ? _value.nuovaPassword
                : nuovaPassword // ignore: cast_nullable_to_non_nullable
                      as String,
            confermaPassword: null == confermaPassword
                ? _value.confermaPassword
                : confermaPassword // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PrimoAccessoRequestImplCopyWith<$Res>
    implements $PrimoAccessoRequestCopyWith<$Res> {
  factory _$$PrimoAccessoRequestImplCopyWith(
    _$PrimoAccessoRequestImpl value,
    $Res Function(_$PrimoAccessoRequestImpl) then,
  ) = __$$PrimoAccessoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String nuovaPassword, String confermaPassword});
}

/// @nodoc
class __$$PrimoAccessoRequestImplCopyWithImpl<$Res>
    extends _$PrimoAccessoRequestCopyWithImpl<$Res, _$PrimoAccessoRequestImpl>
    implements _$$PrimoAccessoRequestImplCopyWith<$Res> {
  __$$PrimoAccessoRequestImplCopyWithImpl(
    _$PrimoAccessoRequestImpl _value,
    $Res Function(_$PrimoAccessoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PrimoAccessoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? nuovaPassword = null, Object? confermaPassword = null}) {
    return _then(
      _$PrimoAccessoRequestImpl(
        nuovaPassword: null == nuovaPassword
            ? _value.nuovaPassword
            : nuovaPassword // ignore: cast_nullable_to_non_nullable
                  as String,
        confermaPassword: null == confermaPassword
            ? _value.confermaPassword
            : confermaPassword // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PrimoAccessoRequestImpl implements _PrimoAccessoRequest {
  const _$PrimoAccessoRequestImpl({
    required this.nuovaPassword,
    required this.confermaPassword,
  });

  factory _$PrimoAccessoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PrimoAccessoRequestImplFromJson(json);

  @override
  final String nuovaPassword;
  @override
  final String confermaPassword;

  @override
  String toString() {
    return 'PrimoAccessoRequest(nuovaPassword: $nuovaPassword, confermaPassword: $confermaPassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PrimoAccessoRequestImpl &&
            (identical(other.nuovaPassword, nuovaPassword) ||
                other.nuovaPassword == nuovaPassword) &&
            (identical(other.confermaPassword, confermaPassword) ||
                other.confermaPassword == confermaPassword));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, nuovaPassword, confermaPassword);

  /// Create a copy of PrimoAccessoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PrimoAccessoRequestImplCopyWith<_$PrimoAccessoRequestImpl> get copyWith =>
      __$$PrimoAccessoRequestImplCopyWithImpl<_$PrimoAccessoRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PrimoAccessoRequestImplToJson(this);
  }
}

abstract class _PrimoAccessoRequest implements PrimoAccessoRequest {
  const factory _PrimoAccessoRequest({
    required final String nuovaPassword,
    required final String confermaPassword,
  }) = _$PrimoAccessoRequestImpl;

  factory _PrimoAccessoRequest.fromJson(Map<String, dynamic> json) =
      _$PrimoAccessoRequestImpl.fromJson;

  @override
  String get nuovaPassword;
  @override
  String get confermaPassword;

  /// Create a copy of PrimoAccessoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PrimoAccessoRequestImplCopyWith<_$PrimoAccessoRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
