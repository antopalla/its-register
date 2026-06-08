// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'password_dimenticata_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PasswordDimenticataRequest _$PasswordDimenticataRequestFromJson(
  Map<String, dynamic> json,
) {
  return _PasswordDimenticataRequest.fromJson(json);
}

/// @nodoc
mixin _$PasswordDimenticataRequest {
  String get username => throw _privateConstructorUsedError;

  /// Serializes this PasswordDimenticataRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PasswordDimenticataRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PasswordDimenticataRequestCopyWith<PasswordDimenticataRequest>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PasswordDimenticataRequestCopyWith<$Res> {
  factory $PasswordDimenticataRequestCopyWith(
    PasswordDimenticataRequest value,
    $Res Function(PasswordDimenticataRequest) then,
  ) =
      _$PasswordDimenticataRequestCopyWithImpl<
        $Res,
        PasswordDimenticataRequest
      >;
  @useResult
  $Res call({String username});
}

/// @nodoc
class _$PasswordDimenticataRequestCopyWithImpl<
  $Res,
  $Val extends PasswordDimenticataRequest
>
    implements $PasswordDimenticataRequestCopyWith<$Res> {
  _$PasswordDimenticataRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PasswordDimenticataRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? username = null}) {
    return _then(
      _value.copyWith(
            username: null == username
                ? _value.username
                : username // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PasswordDimenticataRequestImplCopyWith<$Res>
    implements $PasswordDimenticataRequestCopyWith<$Res> {
  factory _$$PasswordDimenticataRequestImplCopyWith(
    _$PasswordDimenticataRequestImpl value,
    $Res Function(_$PasswordDimenticataRequestImpl) then,
  ) = __$$PasswordDimenticataRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String username});
}

/// @nodoc
class __$$PasswordDimenticataRequestImplCopyWithImpl<$Res>
    extends
        _$PasswordDimenticataRequestCopyWithImpl<
          $Res,
          _$PasswordDimenticataRequestImpl
        >
    implements _$$PasswordDimenticataRequestImplCopyWith<$Res> {
  __$$PasswordDimenticataRequestImplCopyWithImpl(
    _$PasswordDimenticataRequestImpl _value,
    $Res Function(_$PasswordDimenticataRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PasswordDimenticataRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? username = null}) {
    return _then(
      _$PasswordDimenticataRequestImpl(
        username: null == username
            ? _value.username
            : username // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PasswordDimenticataRequestImpl implements _PasswordDimenticataRequest {
  const _$PasswordDimenticataRequestImpl({required this.username});

  factory _$PasswordDimenticataRequestImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$PasswordDimenticataRequestImplFromJson(json);

  @override
  final String username;

  @override
  String toString() {
    return 'PasswordDimenticataRequest(username: $username)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PasswordDimenticataRequestImpl &&
            (identical(other.username, username) ||
                other.username == username));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, username);

  /// Create a copy of PasswordDimenticataRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PasswordDimenticataRequestImplCopyWith<_$PasswordDimenticataRequestImpl>
  get copyWith =>
      __$$PasswordDimenticataRequestImplCopyWithImpl<
        _$PasswordDimenticataRequestImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$PasswordDimenticataRequestImplToJson(this);
  }
}

abstract class _PasswordDimenticataRequest
    implements PasswordDimenticataRequest {
  const factory _PasswordDimenticataRequest({required final String username}) =
      _$PasswordDimenticataRequestImpl;

  factory _PasswordDimenticataRequest.fromJson(Map<String, dynamic> json) =
      _$PasswordDimenticataRequestImpl.fromJson;

  @override
  String get username;

  /// Create a copy of PasswordDimenticataRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PasswordDimenticataRequestImplCopyWith<_$PasswordDimenticataRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
