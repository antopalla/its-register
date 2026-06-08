// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'docente_modulo_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DocenteModuloRequest _$DocenteModuloRequestFromJson(Map<String, dynamic> json) {
  return _DocenteModuloRequest.fromJson(json);
}

/// @nodoc
mixin _$DocenteModuloRequest {
  int get docenteId => throw _privateConstructorUsedError;
  int get moduloId => throw _privateConstructorUsedError;
  int get oreAssegnate => throw _privateConstructorUsedError;

  /// Serializes this DocenteModuloRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocenteModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocenteModuloRequestCopyWith<DocenteModuloRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocenteModuloRequestCopyWith<$Res> {
  factory $DocenteModuloRequestCopyWith(
    DocenteModuloRequest value,
    $Res Function(DocenteModuloRequest) then,
  ) = _$DocenteModuloRequestCopyWithImpl<$Res, DocenteModuloRequest>;
  @useResult
  $Res call({int docenteId, int moduloId, int oreAssegnate});
}

/// @nodoc
class _$DocenteModuloRequestCopyWithImpl<
  $Res,
  $Val extends DocenteModuloRequest
>
    implements $DocenteModuloRequestCopyWith<$Res> {
  _$DocenteModuloRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocenteModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docenteId = null,
    Object? moduloId = null,
    Object? oreAssegnate = null,
  }) {
    return _then(
      _value.copyWith(
            docenteId: null == docenteId
                ? _value.docenteId
                : docenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            moduloId: null == moduloId
                ? _value.moduloId
                : moduloId // ignore: cast_nullable_to_non_nullable
                      as int,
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
abstract class _$$DocenteModuloRequestImplCopyWith<$Res>
    implements $DocenteModuloRequestCopyWith<$Res> {
  factory _$$DocenteModuloRequestImplCopyWith(
    _$DocenteModuloRequestImpl value,
    $Res Function(_$DocenteModuloRequestImpl) then,
  ) = __$$DocenteModuloRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int docenteId, int moduloId, int oreAssegnate});
}

/// @nodoc
class __$$DocenteModuloRequestImplCopyWithImpl<$Res>
    extends _$DocenteModuloRequestCopyWithImpl<$Res, _$DocenteModuloRequestImpl>
    implements _$$DocenteModuloRequestImplCopyWith<$Res> {
  __$$DocenteModuloRequestImplCopyWithImpl(
    _$DocenteModuloRequestImpl _value,
    $Res Function(_$DocenteModuloRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocenteModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docenteId = null,
    Object? moduloId = null,
    Object? oreAssegnate = null,
  }) {
    return _then(
      _$DocenteModuloRequestImpl(
        docenteId: null == docenteId
            ? _value.docenteId
            : docenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        moduloId: null == moduloId
            ? _value.moduloId
            : moduloId // ignore: cast_nullable_to_non_nullable
                  as int,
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
class _$DocenteModuloRequestImpl implements _DocenteModuloRequest {
  const _$DocenteModuloRequestImpl({
    required this.docenteId,
    required this.moduloId,
    required this.oreAssegnate,
  });

  factory _$DocenteModuloRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocenteModuloRequestImplFromJson(json);

  @override
  final int docenteId;
  @override
  final int moduloId;
  @override
  final int oreAssegnate;

  @override
  String toString() {
    return 'DocenteModuloRequest(docenteId: $docenteId, moduloId: $moduloId, oreAssegnate: $oreAssegnate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocenteModuloRequestImpl &&
            (identical(other.docenteId, docenteId) ||
                other.docenteId == docenteId) &&
            (identical(other.moduloId, moduloId) ||
                other.moduloId == moduloId) &&
            (identical(other.oreAssegnate, oreAssegnate) ||
                other.oreAssegnate == oreAssegnate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, docenteId, moduloId, oreAssegnate);

  /// Create a copy of DocenteModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocenteModuloRequestImplCopyWith<_$DocenteModuloRequestImpl>
  get copyWith =>
      __$$DocenteModuloRequestImplCopyWithImpl<_$DocenteModuloRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DocenteModuloRequestImplToJson(this);
  }
}

abstract class _DocenteModuloRequest implements DocenteModuloRequest {
  const factory _DocenteModuloRequest({
    required final int docenteId,
    required final int moduloId,
    required final int oreAssegnate,
  }) = _$DocenteModuloRequestImpl;

  factory _DocenteModuloRequest.fromJson(Map<String, dynamic> json) =
      _$DocenteModuloRequestImpl.fromJson;

  @override
  int get docenteId;
  @override
  int get moduloId;
  @override
  int get oreAssegnate;

  /// Create a copy of DocenteModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocenteModuloRequestImplCopyWith<_$DocenteModuloRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
