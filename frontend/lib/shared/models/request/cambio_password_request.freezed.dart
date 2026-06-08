// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cambio_password_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CambioPasswordRequest _$CambioPasswordRequestFromJson(
  Map<String, dynamic> json,
) {
  return _CambioPasswordRequest.fromJson(json);
}

/// @nodoc
mixin _$CambioPasswordRequest {
  String get passwordAttuale => throw _privateConstructorUsedError;
  String get nuovaPassword => throw _privateConstructorUsedError;
  String get confermaPassword => throw _privateConstructorUsedError;

  /// Serializes this CambioPasswordRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CambioPasswordRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CambioPasswordRequestCopyWith<CambioPasswordRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CambioPasswordRequestCopyWith<$Res> {
  factory $CambioPasswordRequestCopyWith(
    CambioPasswordRequest value,
    $Res Function(CambioPasswordRequest) then,
  ) = _$CambioPasswordRequestCopyWithImpl<$Res, CambioPasswordRequest>;
  @useResult
  $Res call({
    String passwordAttuale,
    String nuovaPassword,
    String confermaPassword,
  });
}

/// @nodoc
class _$CambioPasswordRequestCopyWithImpl<
  $Res,
  $Val extends CambioPasswordRequest
>
    implements $CambioPasswordRequestCopyWith<$Res> {
  _$CambioPasswordRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CambioPasswordRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passwordAttuale = null,
    Object? nuovaPassword = null,
    Object? confermaPassword = null,
  }) {
    return _then(
      _value.copyWith(
            passwordAttuale: null == passwordAttuale
                ? _value.passwordAttuale
                : passwordAttuale // ignore: cast_nullable_to_non_nullable
                      as String,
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
abstract class _$$CambioPasswordRequestImplCopyWith<$Res>
    implements $CambioPasswordRequestCopyWith<$Res> {
  factory _$$CambioPasswordRequestImplCopyWith(
    _$CambioPasswordRequestImpl value,
    $Res Function(_$CambioPasswordRequestImpl) then,
  ) = __$$CambioPasswordRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String passwordAttuale,
    String nuovaPassword,
    String confermaPassword,
  });
}

/// @nodoc
class __$$CambioPasswordRequestImplCopyWithImpl<$Res>
    extends
        _$CambioPasswordRequestCopyWithImpl<$Res, _$CambioPasswordRequestImpl>
    implements _$$CambioPasswordRequestImplCopyWith<$Res> {
  __$$CambioPasswordRequestImplCopyWithImpl(
    _$CambioPasswordRequestImpl _value,
    $Res Function(_$CambioPasswordRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CambioPasswordRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? passwordAttuale = null,
    Object? nuovaPassword = null,
    Object? confermaPassword = null,
  }) {
    return _then(
      _$CambioPasswordRequestImpl(
        passwordAttuale: null == passwordAttuale
            ? _value.passwordAttuale
            : passwordAttuale // ignore: cast_nullable_to_non_nullable
                  as String,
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
class _$CambioPasswordRequestImpl implements _CambioPasswordRequest {
  const _$CambioPasswordRequestImpl({
    required this.passwordAttuale,
    required this.nuovaPassword,
    required this.confermaPassword,
  });

  factory _$CambioPasswordRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CambioPasswordRequestImplFromJson(json);

  @override
  final String passwordAttuale;
  @override
  final String nuovaPassword;
  @override
  final String confermaPassword;

  @override
  String toString() {
    return 'CambioPasswordRequest(passwordAttuale: $passwordAttuale, nuovaPassword: $nuovaPassword, confermaPassword: $confermaPassword)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CambioPasswordRequestImpl &&
            (identical(other.passwordAttuale, passwordAttuale) ||
                other.passwordAttuale == passwordAttuale) &&
            (identical(other.nuovaPassword, nuovaPassword) ||
                other.nuovaPassword == nuovaPassword) &&
            (identical(other.confermaPassword, confermaPassword) ||
                other.confermaPassword == confermaPassword));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    passwordAttuale,
    nuovaPassword,
    confermaPassword,
  );

  /// Create a copy of CambioPasswordRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CambioPasswordRequestImplCopyWith<_$CambioPasswordRequestImpl>
  get copyWith =>
      __$$CambioPasswordRequestImplCopyWithImpl<_$CambioPasswordRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CambioPasswordRequestImplToJson(this);
  }
}

abstract class _CambioPasswordRequest implements CambioPasswordRequest {
  const factory _CambioPasswordRequest({
    required final String passwordAttuale,
    required final String nuovaPassword,
    required final String confermaPassword,
  }) = _$CambioPasswordRequestImpl;

  factory _CambioPasswordRequest.fromJson(Map<String, dynamic> json) =
      _$CambioPasswordRequestImpl.fromJson;

  @override
  String get passwordAttuale;
  @override
  String get nuovaPassword;
  @override
  String get confermaPassword;

  /// Create a copy of CambioPasswordRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CambioPasswordRequestImplCopyWith<_$CambioPasswordRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
