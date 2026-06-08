// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'partecipante_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

PartecipanteRequest _$PartecipanteRequestFromJson(Map<String, dynamic> json) {
  return _PartecipanteRequest.fromJson(json);
}

/// @nodoc
mixin _$PartecipanteRequest {
  int get utenteId => throw _privateConstructorUsedError;

  /// Serializes this PartecipanteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of PartecipanteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $PartecipanteRequestCopyWith<PartecipanteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $PartecipanteRequestCopyWith<$Res> {
  factory $PartecipanteRequestCopyWith(
    PartecipanteRequest value,
    $Res Function(PartecipanteRequest) then,
  ) = _$PartecipanteRequestCopyWithImpl<$Res, PartecipanteRequest>;
  @useResult
  $Res call({int utenteId});
}

/// @nodoc
class _$PartecipanteRequestCopyWithImpl<$Res, $Val extends PartecipanteRequest>
    implements $PartecipanteRequestCopyWith<$Res> {
  _$PartecipanteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of PartecipanteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? utenteId = null}) {
    return _then(
      _value.copyWith(
            utenteId: null == utenteId
                ? _value.utenteId
                : utenteId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$PartecipanteRequestImplCopyWith<$Res>
    implements $PartecipanteRequestCopyWith<$Res> {
  factory _$$PartecipanteRequestImplCopyWith(
    _$PartecipanteRequestImpl value,
    $Res Function(_$PartecipanteRequestImpl) then,
  ) = __$$PartecipanteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int utenteId});
}

/// @nodoc
class __$$PartecipanteRequestImplCopyWithImpl<$Res>
    extends _$PartecipanteRequestCopyWithImpl<$Res, _$PartecipanteRequestImpl>
    implements _$$PartecipanteRequestImplCopyWith<$Res> {
  __$$PartecipanteRequestImplCopyWithImpl(
    _$PartecipanteRequestImpl _value,
    $Res Function(_$PartecipanteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of PartecipanteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? utenteId = null}) {
    return _then(
      _$PartecipanteRequestImpl(
        utenteId: null == utenteId
            ? _value.utenteId
            : utenteId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$PartecipanteRequestImpl implements _PartecipanteRequest {
  const _$PartecipanteRequestImpl({required this.utenteId});

  factory _$PartecipanteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$PartecipanteRequestImplFromJson(json);

  @override
  final int utenteId;

  @override
  String toString() {
    return 'PartecipanteRequest(utenteId: $utenteId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$PartecipanteRequestImpl &&
            (identical(other.utenteId, utenteId) ||
                other.utenteId == utenteId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, utenteId);

  /// Create a copy of PartecipanteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$PartecipanteRequestImplCopyWith<_$PartecipanteRequestImpl> get copyWith =>
      __$$PartecipanteRequestImplCopyWithImpl<_$PartecipanteRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$PartecipanteRequestImplToJson(this);
  }
}

abstract class _PartecipanteRequest implements PartecipanteRequest {
  const factory _PartecipanteRequest({required final int utenteId}) =
      _$PartecipanteRequestImpl;

  factory _PartecipanteRequest.fromJson(Map<String, dynamic> json) =
      _$PartecipanteRequestImpl.fromJson;

  @override
  int get utenteId;

  /// Create a copy of PartecipanteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$PartecipanteRequestImplCopyWith<_$PartecipanteRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
