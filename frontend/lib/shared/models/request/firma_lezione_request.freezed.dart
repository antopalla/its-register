// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'firma_lezione_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FirmaLezioneRequest _$FirmaLezioneRequestFromJson(Map<String, dynamic> json) {
  return _FirmaLezioneRequest.fromJson(json);
}

/// @nodoc
mixin _$FirmaLezioneRequest {
  List<AssenzaRequest> get assenze => throw _privateConstructorUsedError;

  /// Serializes this FirmaLezioneRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FirmaLezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FirmaLezioneRequestCopyWith<FirmaLezioneRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FirmaLezioneRequestCopyWith<$Res> {
  factory $FirmaLezioneRequestCopyWith(
    FirmaLezioneRequest value,
    $Res Function(FirmaLezioneRequest) then,
  ) = _$FirmaLezioneRequestCopyWithImpl<$Res, FirmaLezioneRequest>;
  @useResult
  $Res call({List<AssenzaRequest> assenze});
}

/// @nodoc
class _$FirmaLezioneRequestCopyWithImpl<$Res, $Val extends FirmaLezioneRequest>
    implements $FirmaLezioneRequestCopyWith<$Res> {
  _$FirmaLezioneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FirmaLezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? assenze = null}) {
    return _then(
      _value.copyWith(
            assenze: null == assenze
                ? _value.assenze
                : assenze // ignore: cast_nullable_to_non_nullable
                      as List<AssenzaRequest>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FirmaLezioneRequestImplCopyWith<$Res>
    implements $FirmaLezioneRequestCopyWith<$Res> {
  factory _$$FirmaLezioneRequestImplCopyWith(
    _$FirmaLezioneRequestImpl value,
    $Res Function(_$FirmaLezioneRequestImpl) then,
  ) = __$$FirmaLezioneRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({List<AssenzaRequest> assenze});
}

/// @nodoc
class __$$FirmaLezioneRequestImplCopyWithImpl<$Res>
    extends _$FirmaLezioneRequestCopyWithImpl<$Res, _$FirmaLezioneRequestImpl>
    implements _$$FirmaLezioneRequestImplCopyWith<$Res> {
  __$$FirmaLezioneRequestImplCopyWithImpl(
    _$FirmaLezioneRequestImpl _value,
    $Res Function(_$FirmaLezioneRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FirmaLezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? assenze = null}) {
    return _then(
      _$FirmaLezioneRequestImpl(
        assenze: null == assenze
            ? _value._assenze
            : assenze // ignore: cast_nullable_to_non_nullable
                  as List<AssenzaRequest>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FirmaLezioneRequestImpl implements _FirmaLezioneRequest {
  const _$FirmaLezioneRequestImpl({required final List<AssenzaRequest> assenze})
    : _assenze = assenze;

  factory _$FirmaLezioneRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$FirmaLezioneRequestImplFromJson(json);

  final List<AssenzaRequest> _assenze;
  @override
  List<AssenzaRequest> get assenze {
    if (_assenze is EqualUnmodifiableListView) return _assenze;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_assenze);
  }

  @override
  String toString() {
    return 'FirmaLezioneRequest(assenze: $assenze)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FirmaLezioneRequestImpl &&
            const DeepCollectionEquality().equals(other._assenze, _assenze));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, const DeepCollectionEquality().hash(_assenze));

  /// Create a copy of FirmaLezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FirmaLezioneRequestImplCopyWith<_$FirmaLezioneRequestImpl> get copyWith =>
      __$$FirmaLezioneRequestImplCopyWithImpl<_$FirmaLezioneRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FirmaLezioneRequestImplToJson(this);
  }
}

abstract class _FirmaLezioneRequest implements FirmaLezioneRequest {
  const factory _FirmaLezioneRequest({
    required final List<AssenzaRequest> assenze,
  }) = _$FirmaLezioneRequestImpl;

  factory _FirmaLezioneRequest.fromJson(Map<String, dynamic> json) =
      _$FirmaLezioneRequestImpl.fromJson;

  @override
  List<AssenzaRequest> get assenze;

  /// Create a copy of FirmaLezioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FirmaLezioneRequestImplCopyWith<_$FirmaLezioneRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
