// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storico_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StoricoResponse _$StoricoResponseFromJson(Map<String, dynamic> json) {
  return _StoricoResponse.fromJson(json);
}

/// @nodoc
mixin _$StoricoResponse {
  List<MessageResponse> get messaggi => throw _privateConstructorUsedError;

  /// Serializes this StoricoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoricoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoricoResponseCopyWith<StoricoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoricoResponseCopyWith<$Res> {
  factory $StoricoResponseCopyWith(
    StoricoResponse value,
    $Res Function(StoricoResponse) then,
  ) = _$StoricoResponseCopyWithImpl<$Res, StoricoResponse>;
  @useResult
  $Res call({List<MessageResponse> messaggi});
}

/// @nodoc
class _$StoricoResponseCopyWithImpl<$Res, $Val extends StoricoResponse>
    implements $StoricoResponseCopyWith<$Res> {
  _$StoricoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoricoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? messaggi = null}) {
    return _then(
      _value.copyWith(
            messaggi: null == messaggi
                ? _value.messaggi
                : messaggi // ignore: cast_nullable_to_non_nullable
                      as List<MessageResponse>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoricoResponseImplCopyWith<$Res>
    implements $StoricoResponseCopyWith<$Res> {
  factory _$$StoricoResponseImplCopyWith(
    _$StoricoResponseImpl value,
    $Res Function(_$StoricoResponseImpl) then,
  ) = __$$StoricoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<MessageResponse> messaggi});
}

/// @nodoc
class __$$StoricoResponseImplCopyWithImpl<$Res>
    extends _$StoricoResponseCopyWithImpl<$Res, _$StoricoResponseImpl>
    implements _$$StoricoResponseImplCopyWith<$Res> {
  __$$StoricoResponseImplCopyWithImpl(
    _$StoricoResponseImpl _value,
    $Res Function(_$StoricoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoricoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? messaggi = null}) {
    return _then(
      _$StoricoResponseImpl(
        messaggi: null == messaggi
            ? _value._messaggi
            : messaggi // ignore: cast_nullable_to_non_nullable
                  as List<MessageResponse>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoricoResponseImpl implements _StoricoResponse {
  const _$StoricoResponseImpl({required final List<MessageResponse> messaggi})
    : _messaggi = messaggi;

  factory _$StoricoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoricoResponseImplFromJson(json);

  final List<MessageResponse> _messaggi;
  @override
  List<MessageResponse> get messaggi {
    if (_messaggi is EqualUnmodifiableListView) return _messaggi;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_messaggi);
  }

  @override
  String toString() {
    return 'StoricoResponse(messaggi: $messaggi)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoricoResponseImpl &&
            const DeepCollectionEquality().equals(other._messaggi, _messaggi));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_messaggi));

  /// Create a copy of StoricoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoricoResponseImplCopyWith<_$StoricoResponseImpl> get copyWith =>
      __$$StoricoResponseImplCopyWithImpl<_$StoricoResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StoricoResponseImplToJson(this);
  }
}

abstract class _StoricoResponse implements StoricoResponse {
  const factory _StoricoResponse({
    required final List<MessageResponse> messaggi,
  }) = _$StoricoResponseImpl;

  factory _StoricoResponse.fromJson(Map<String, dynamic> json) =
      _$StoricoResponseImpl.fromJson;

  @override
  List<MessageResponse> get messaggi;

  /// Create a copy of StoricoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoricoResponseImplCopyWith<_$StoricoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
