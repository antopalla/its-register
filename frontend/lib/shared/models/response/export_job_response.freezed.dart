// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_job_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ExportJobResponse _$ExportJobResponseFromJson(Map<String, dynamic> json) {
  return _ExportJobResponse.fromJson(json);
}

/// @nodoc
mixin _$ExportJobResponse {
  String get jobId => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;

  /// Serializes this ExportJobResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExportJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExportJobResponseCopyWith<ExportJobResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExportJobResponseCopyWith<$Res> {
  factory $ExportJobResponseCopyWith(
    ExportJobResponse value,
    $Res Function(ExportJobResponse) then,
  ) = _$ExportJobResponseCopyWithImpl<$Res, ExportJobResponse>;
  @useResult
  $Res call({String jobId, String stato});
}

/// @nodoc
class _$ExportJobResponseCopyWithImpl<$Res, $Val extends ExportJobResponse>
    implements $ExportJobResponseCopyWith<$Res> {
  _$ExportJobResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExportJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? jobId = null, Object? stato = null}) {
    return _then(
      _value.copyWith(
            jobId: null == jobId
                ? _value.jobId
                : jobId // ignore: cast_nullable_to_non_nullable
                      as String,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExportJobResponseImplCopyWith<$Res>
    implements $ExportJobResponseCopyWith<$Res> {
  factory _$$ExportJobResponseImplCopyWith(
    _$ExportJobResponseImpl value,
    $Res Function(_$ExportJobResponseImpl) then,
  ) = __$$ExportJobResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String jobId, String stato});
}

/// @nodoc
class __$$ExportJobResponseImplCopyWithImpl<$Res>
    extends _$ExportJobResponseCopyWithImpl<$Res, _$ExportJobResponseImpl>
    implements _$$ExportJobResponseImplCopyWith<$Res> {
  __$$ExportJobResponseImplCopyWithImpl(
    _$ExportJobResponseImpl _value,
    $Res Function(_$ExportJobResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExportJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? jobId = null, Object? stato = null}) {
    return _then(
      _$ExportJobResponseImpl(
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExportJobResponseImpl implements _ExportJobResponse {
  const _$ExportJobResponseImpl({required this.jobId, required this.stato});

  factory _$ExportJobResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExportJobResponseImplFromJson(json);

  @override
  final String jobId;
  @override
  final String stato;

  @override
  String toString() {
    return 'ExportJobResponse(jobId: $jobId, stato: $stato)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExportJobResponseImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.stato, stato) || other.stato == stato));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, jobId, stato);

  /// Create a copy of ExportJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExportJobResponseImplCopyWith<_$ExportJobResponseImpl> get copyWith =>
      __$$ExportJobResponseImplCopyWithImpl<_$ExportJobResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ExportJobResponseImplToJson(this);
  }
}

abstract class _ExportJobResponse implements ExportJobResponse {
  const factory _ExportJobResponse({
    required final String jobId,
    required final String stato,
  }) = _$ExportJobResponseImpl;

  factory _ExportJobResponse.fromJson(Map<String, dynamic> json) =
      _$ExportJobResponseImpl.fromJson;

  @override
  String get jobId;
  @override
  String get stato;

  /// Create a copy of ExportJobResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExportJobResponseImplCopyWith<_$ExportJobResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
