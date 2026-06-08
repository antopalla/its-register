// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_job_status_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ExportJobStatusResponse _$ExportJobStatusResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ExportJobStatusResponse.fromJson(json);
}

/// @nodoc
mixin _$ExportJobStatusResponse {
  String get jobId => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  String? get errore => throw _privateConstructorUsedError;
  String? get dataCompletamento => throw _privateConstructorUsedError;

  /// Serializes this ExportJobStatusResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExportJobStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExportJobStatusResponseCopyWith<ExportJobStatusResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExportJobStatusResponseCopyWith<$Res> {
  factory $ExportJobStatusResponseCopyWith(
    ExportJobStatusResponse value,
    $Res Function(ExportJobStatusResponse) then,
  ) = _$ExportJobStatusResponseCopyWithImpl<$Res, ExportJobStatusResponse>;
  @useResult
  $Res call({
    String jobId,
    String stato,
    String? errore,
    String? dataCompletamento,
  });
}

/// @nodoc
class _$ExportJobStatusResponseCopyWithImpl<
  $Res,
  $Val extends ExportJobStatusResponse
>
    implements $ExportJobStatusResponseCopyWith<$Res> {
  _$ExportJobStatusResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExportJobStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? stato = null,
    Object? errore = freezed,
    Object? dataCompletamento = freezed,
  }) {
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
            errore: freezed == errore
                ? _value.errore
                : errore // ignore: cast_nullable_to_non_nullable
                      as String?,
            dataCompletamento: freezed == dataCompletamento
                ? _value.dataCompletamento
                : dataCompletamento // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExportJobStatusResponseImplCopyWith<$Res>
    implements $ExportJobStatusResponseCopyWith<$Res> {
  factory _$$ExportJobStatusResponseImplCopyWith(
    _$ExportJobStatusResponseImpl value,
    $Res Function(_$ExportJobStatusResponseImpl) then,
  ) = __$$ExportJobStatusResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String jobId,
    String stato,
    String? errore,
    String? dataCompletamento,
  });
}

/// @nodoc
class __$$ExportJobStatusResponseImplCopyWithImpl<$Res>
    extends
        _$ExportJobStatusResponseCopyWithImpl<
          $Res,
          _$ExportJobStatusResponseImpl
        >
    implements _$$ExportJobStatusResponseImplCopyWith<$Res> {
  __$$ExportJobStatusResponseImplCopyWithImpl(
    _$ExportJobStatusResponseImpl _value,
    $Res Function(_$ExportJobStatusResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExportJobStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? jobId = null,
    Object? stato = null,
    Object? errore = freezed,
    Object? dataCompletamento = freezed,
  }) {
    return _then(
      _$ExportJobStatusResponseImpl(
        jobId: null == jobId
            ? _value.jobId
            : jobId // ignore: cast_nullable_to_non_nullable
                  as String,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        errore: freezed == errore
            ? _value.errore
            : errore // ignore: cast_nullable_to_non_nullable
                  as String?,
        dataCompletamento: freezed == dataCompletamento
            ? _value.dataCompletamento
            : dataCompletamento // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExportJobStatusResponseImpl implements _ExportJobStatusResponse {
  const _$ExportJobStatusResponseImpl({
    required this.jobId,
    required this.stato,
    this.errore,
    this.dataCompletamento,
  });

  factory _$ExportJobStatusResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExportJobStatusResponseImplFromJson(json);

  @override
  final String jobId;
  @override
  final String stato;
  @override
  final String? errore;
  @override
  final String? dataCompletamento;

  @override
  String toString() {
    return 'ExportJobStatusResponse(jobId: $jobId, stato: $stato, errore: $errore, dataCompletamento: $dataCompletamento)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExportJobStatusResponseImpl &&
            (identical(other.jobId, jobId) || other.jobId == jobId) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.errore, errore) || other.errore == errore) &&
            (identical(other.dataCompletamento, dataCompletamento) ||
                other.dataCompletamento == dataCompletamento));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, jobId, stato, errore, dataCompletamento);

  /// Create a copy of ExportJobStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExportJobStatusResponseImplCopyWith<_$ExportJobStatusResponseImpl>
  get copyWith =>
      __$$ExportJobStatusResponseImplCopyWithImpl<
        _$ExportJobStatusResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExportJobStatusResponseImplToJson(this);
  }
}

abstract class _ExportJobStatusResponse implements ExportJobStatusResponse {
  const factory _ExportJobStatusResponse({
    required final String jobId,
    required final String stato,
    final String? errore,
    final String? dataCompletamento,
  }) = _$ExportJobStatusResponseImpl;

  factory _ExportJobStatusResponse.fromJson(Map<String, dynamic> json) =
      _$ExportJobStatusResponseImpl.fromJson;

  @override
  String get jobId;
  @override
  String get stato;
  @override
  String? get errore;
  @override
  String? get dataCompletamento;

  /// Create a copy of ExportJobStatusResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExportJobStatusResponseImplCopyWith<_$ExportJobStatusResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
