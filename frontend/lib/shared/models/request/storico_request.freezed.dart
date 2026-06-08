// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'storico_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

StoricoRequest _$StoricoRequestFromJson(Map<String, dynamic> json) {
  return _StoricoRequest.fromJson(json);
}

/// @nodoc
mixin _$StoricoRequest {
  int get conversazioneId => throw _privateConstructorUsedError;

  /// ID dell'ultimo messaggio già in cache locale. Il server invia solo i successivi.
  int get ultimoMessaggioId => throw _privateConstructorUsedError;

  /// Serializes this StoricoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StoricoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StoricoRequestCopyWith<StoricoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StoricoRequestCopyWith<$Res> {
  factory $StoricoRequestCopyWith(
    StoricoRequest value,
    $Res Function(StoricoRequest) then,
  ) = _$StoricoRequestCopyWithImpl<$Res, StoricoRequest>;
  @useResult
  $Res call({int conversazioneId, int ultimoMessaggioId});
}

/// @nodoc
class _$StoricoRequestCopyWithImpl<$Res, $Val extends StoricoRequest>
    implements $StoricoRequestCopyWith<$Res> {
  _$StoricoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StoricoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversazioneId = null,
    Object? ultimoMessaggioId = null,
  }) {
    return _then(
      _value.copyWith(
            conversazioneId: null == conversazioneId
                ? _value.conversazioneId
                : conversazioneId // ignore: cast_nullable_to_non_nullable
                      as int,
            ultimoMessaggioId: null == ultimoMessaggioId
                ? _value.ultimoMessaggioId
                : ultimoMessaggioId // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StoricoRequestImplCopyWith<$Res>
    implements $StoricoRequestCopyWith<$Res> {
  factory _$$StoricoRequestImplCopyWith(
    _$StoricoRequestImpl value,
    $Res Function(_$StoricoRequestImpl) then,
  ) = __$$StoricoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int conversazioneId, int ultimoMessaggioId});
}

/// @nodoc
class __$$StoricoRequestImplCopyWithImpl<$Res>
    extends _$StoricoRequestCopyWithImpl<$Res, _$StoricoRequestImpl>
    implements _$$StoricoRequestImplCopyWith<$Res> {
  __$$StoricoRequestImplCopyWithImpl(
    _$StoricoRequestImpl _value,
    $Res Function(_$StoricoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StoricoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? conversazioneId = null,
    Object? ultimoMessaggioId = null,
  }) {
    return _then(
      _$StoricoRequestImpl(
        conversazioneId: null == conversazioneId
            ? _value.conversazioneId
            : conversazioneId // ignore: cast_nullable_to_non_nullable
                  as int,
        ultimoMessaggioId: null == ultimoMessaggioId
            ? _value.ultimoMessaggioId
            : ultimoMessaggioId // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StoricoRequestImpl implements _StoricoRequest {
  const _$StoricoRequestImpl({
    required this.conversazioneId,
    required this.ultimoMessaggioId,
  });

  factory _$StoricoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$StoricoRequestImplFromJson(json);

  @override
  final int conversazioneId;

  /// ID dell'ultimo messaggio già in cache locale. Il server invia solo i successivi.
  @override
  final int ultimoMessaggioId;

  @override
  String toString() {
    return 'StoricoRequest(conversazioneId: $conversazioneId, ultimoMessaggioId: $ultimoMessaggioId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StoricoRequestImpl &&
            (identical(other.conversazioneId, conversazioneId) ||
                other.conversazioneId == conversazioneId) &&
            (identical(other.ultimoMessaggioId, ultimoMessaggioId) ||
                other.ultimoMessaggioId == ultimoMessaggioId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, conversazioneId, ultimoMessaggioId);

  /// Create a copy of StoricoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StoricoRequestImplCopyWith<_$StoricoRequestImpl> get copyWith =>
      __$$StoricoRequestImplCopyWithImpl<_$StoricoRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$StoricoRequestImplToJson(this);
  }
}

abstract class _StoricoRequest implements StoricoRequest {
  const factory _StoricoRequest({
    required final int conversazioneId,
    required final int ultimoMessaggioId,
  }) = _$StoricoRequestImpl;

  factory _StoricoRequest.fromJson(Map<String, dynamic> json) =
      _$StoricoRequestImpl.fromJson;

  @override
  int get conversazioneId;

  /// ID dell'ultimo messaggio già in cache locale. Il server invia solo i successivi.
  @override
  int get ultimoMessaggioId;

  /// Create a copy of StoricoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StoricoRequestImplCopyWith<_$StoricoRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
