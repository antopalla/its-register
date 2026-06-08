// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'lezioni_stats_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

LezioniStatsResponse _$LezioniStatsResponseFromJson(Map<String, dynamic> json) {
  return _LezioniStatsResponse.fromJson(json);
}

/// @nodoc
mixin _$LezioniStatsResponse {
  /// Numero di lezioni in stato PIANIFICATA nelle edizioni attive.
  int get pianificate => throw _privateConstructorUsedError;

  /// Numero di lezioni in stato IN_CORSO nelle edizioni attive.
  int get inCorso => throw _privateConstructorUsedError;

  /// Numero di lezioni in stato COMPLETATA nelle edizioni attive.
  int get completate => throw _privateConstructorUsedError;

  /// Serializes this LezioniStatsResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of LezioniStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $LezioniStatsResponseCopyWith<LezioniStatsResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $LezioniStatsResponseCopyWith<$Res> {
  factory $LezioniStatsResponseCopyWith(
    LezioniStatsResponse value,
    $Res Function(LezioniStatsResponse) then,
  ) = _$LezioniStatsResponseCopyWithImpl<$Res, LezioniStatsResponse>;
  @useResult
  $Res call({int pianificate, int inCorso, int completate});
}

/// @nodoc
class _$LezioniStatsResponseCopyWithImpl<
  $Res,
  $Val extends LezioniStatsResponse
>
    implements $LezioniStatsResponseCopyWith<$Res> {
  _$LezioniStatsResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of LezioniStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pianificate = null,
    Object? inCorso = null,
    Object? completate = null,
  }) {
    return _then(
      _value.copyWith(
            pianificate: null == pianificate
                ? _value.pianificate
                : pianificate // ignore: cast_nullable_to_non_nullable
                      as int,
            inCorso: null == inCorso
                ? _value.inCorso
                : inCorso // ignore: cast_nullable_to_non_nullable
                      as int,
            completate: null == completate
                ? _value.completate
                : completate // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$LezioniStatsResponseImplCopyWith<$Res>
    implements $LezioniStatsResponseCopyWith<$Res> {
  factory _$$LezioniStatsResponseImplCopyWith(
    _$LezioniStatsResponseImpl value,
    $Res Function(_$LezioniStatsResponseImpl) then,
  ) = __$$LezioniStatsResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int pianificate, int inCorso, int completate});
}

/// @nodoc
class __$$LezioniStatsResponseImplCopyWithImpl<$Res>
    extends _$LezioniStatsResponseCopyWithImpl<$Res, _$LezioniStatsResponseImpl>
    implements _$$LezioniStatsResponseImplCopyWith<$Res> {
  __$$LezioniStatsResponseImplCopyWithImpl(
    _$LezioniStatsResponseImpl _value,
    $Res Function(_$LezioniStatsResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of LezioniStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? pianificate = null,
    Object? inCorso = null,
    Object? completate = null,
  }) {
    return _then(
      _$LezioniStatsResponseImpl(
        pianificate: null == pianificate
            ? _value.pianificate
            : pianificate // ignore: cast_nullable_to_non_nullable
                  as int,
        inCorso: null == inCorso
            ? _value.inCorso
            : inCorso // ignore: cast_nullable_to_non_nullable
                  as int,
        completate: null == completate
            ? _value.completate
            : completate // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$LezioniStatsResponseImpl implements _LezioniStatsResponse {
  const _$LezioniStatsResponseImpl({
    required this.pianificate,
    required this.inCorso,
    required this.completate,
  });

  factory _$LezioniStatsResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$LezioniStatsResponseImplFromJson(json);

  /// Numero di lezioni in stato PIANIFICATA nelle edizioni attive.
  @override
  final int pianificate;

  /// Numero di lezioni in stato IN_CORSO nelle edizioni attive.
  @override
  final int inCorso;

  /// Numero di lezioni in stato COMPLETATA nelle edizioni attive.
  @override
  final int completate;

  @override
  String toString() {
    return 'LezioniStatsResponse(pianificate: $pianificate, inCorso: $inCorso, completate: $completate)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$LezioniStatsResponseImpl &&
            (identical(other.pianificate, pianificate) ||
                other.pianificate == pianificate) &&
            (identical(other.inCorso, inCorso) || other.inCorso == inCorso) &&
            (identical(other.completate, completate) ||
                other.completate == completate));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, pianificate, inCorso, completate);

  /// Create a copy of LezioniStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$LezioniStatsResponseImplCopyWith<_$LezioniStatsResponseImpl>
  get copyWith =>
      __$$LezioniStatsResponseImplCopyWithImpl<_$LezioniStatsResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$LezioniStatsResponseImplToJson(this);
  }
}

abstract class _LezioniStatsResponse implements LezioniStatsResponse {
  const factory _LezioniStatsResponse({
    required final int pianificate,
    required final int inCorso,
    required final int completate,
  }) = _$LezioniStatsResponseImpl;

  factory _LezioniStatsResponse.fromJson(Map<String, dynamic> json) =
      _$LezioniStatsResponseImpl.fromJson;

  /// Numero di lezioni in stato PIANIFICATA nelle edizioni attive.
  @override
  int get pianificate;

  /// Numero di lezioni in stato IN_CORSO nelle edizioni attive.
  @override
  int get inCorso;

  /// Numero di lezioni in stato COMPLETATA nelle edizioni attive.
  @override
  int get completate;

  /// Create a copy of LezioniStatsResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$LezioniStatsResponseImplCopyWith<_$LezioniStatsResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
