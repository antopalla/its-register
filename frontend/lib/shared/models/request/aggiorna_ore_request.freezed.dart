// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'aggiorna_ore_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AggiornaOreRequest _$AggiornaOreRequestFromJson(Map<String, dynamic> json) {
  return _AggiornaOreRequest.fromJson(json);
}

/// @nodoc
mixin _$AggiornaOreRequest {
  int get oreAssegnate => throw _privateConstructorUsedError;

  /// Serializes this AggiornaOreRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AggiornaOreRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AggiornaOreRequestCopyWith<AggiornaOreRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AggiornaOreRequestCopyWith<$Res> {
  factory $AggiornaOreRequestCopyWith(
    AggiornaOreRequest value,
    $Res Function(AggiornaOreRequest) then,
  ) = _$AggiornaOreRequestCopyWithImpl<$Res, AggiornaOreRequest>;
  @useResult
  $Res call({int oreAssegnate});
}

/// @nodoc
class _$AggiornaOreRequestCopyWithImpl<$Res, $Val extends AggiornaOreRequest>
    implements $AggiornaOreRequestCopyWith<$Res> {
  _$AggiornaOreRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AggiornaOreRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? oreAssegnate = null}) {
    return _then(
      _value.copyWith(
            oreAssegnate: null == oreAssegnate
                ? _value.oreAssegnate
                : oreAssegnate // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AggiornaOreRequestImplCopyWith<$Res>
    implements $AggiornaOreRequestCopyWith<$Res> {
  factory _$$AggiornaOreRequestImplCopyWith(
    _$AggiornaOreRequestImpl value,
    $Res Function(_$AggiornaOreRequestImpl) then,
  ) = __$$AggiornaOreRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int oreAssegnate});
}

/// @nodoc
class __$$AggiornaOreRequestImplCopyWithImpl<$Res>
    extends _$AggiornaOreRequestCopyWithImpl<$Res, _$AggiornaOreRequestImpl>
    implements _$$AggiornaOreRequestImplCopyWith<$Res> {
  __$$AggiornaOreRequestImplCopyWithImpl(
    _$AggiornaOreRequestImpl _value,
    $Res Function(_$AggiornaOreRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AggiornaOreRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? oreAssegnate = null}) {
    return _then(
      _$AggiornaOreRequestImpl(
        oreAssegnate: null == oreAssegnate
            ? _value.oreAssegnate
            : oreAssegnate // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AggiornaOreRequestImpl implements _AggiornaOreRequest {
  const _$AggiornaOreRequestImpl({required this.oreAssegnate});

  factory _$AggiornaOreRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AggiornaOreRequestImplFromJson(json);

  @override
  final int oreAssegnate;

  @override
  String toString() {
    return 'AggiornaOreRequest(oreAssegnate: $oreAssegnate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AggiornaOreRequestImpl &&
            (identical(other.oreAssegnate, oreAssegnate) ||
                other.oreAssegnate == oreAssegnate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, oreAssegnate);

  /// Create a copy of AggiornaOreRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AggiornaOreRequestImplCopyWith<_$AggiornaOreRequestImpl> get copyWith =>
      __$$AggiornaOreRequestImplCopyWithImpl<_$AggiornaOreRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AggiornaOreRequestImplToJson(this);
  }
}

abstract class _AggiornaOreRequest implements AggiornaOreRequest {
  const factory _AggiornaOreRequest({required final int oreAssegnate}) =
      _$AggiornaOreRequestImpl;

  factory _AggiornaOreRequest.fromJson(Map<String, dynamic> json) =
      _$AggiornaOreRequestImpl.fromJson;

  @override
  int get oreAssegnate;

  /// Create a copy of AggiornaOreRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AggiornaOreRequestImplCopyWith<_$AggiornaOreRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
