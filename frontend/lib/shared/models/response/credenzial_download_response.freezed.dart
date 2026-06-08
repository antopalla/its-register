// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'credenzial_download_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CredenzialDownloadResponse _$CredenzialDownloadResponseFromJson(
  Map<String, dynamic> json,
) {
  return _CredenzialDownloadResponse.fromJson(json);
}

/// @nodoc
mixin _$CredenzialDownloadResponse {
  String get downloadUrl => throw _privateConstructorUsedError;
  int get scadenzaOre => throw _privateConstructorUsedError;

  /// Serializes this CredenzialDownloadResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CredenzialDownloadResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CredenzialDownloadResponseCopyWith<CredenzialDownloadResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CredenzialDownloadResponseCopyWith<$Res> {
  factory $CredenzialDownloadResponseCopyWith(
    CredenzialDownloadResponse value,
    $Res Function(CredenzialDownloadResponse) then,
  ) =
      _$CredenzialDownloadResponseCopyWithImpl<
        $Res,
        CredenzialDownloadResponse
      >;
  @useResult
  $Res call({String downloadUrl, int scadenzaOre});
}

/// @nodoc
class _$CredenzialDownloadResponseCopyWithImpl<
  $Res,
  $Val extends CredenzialDownloadResponse
>
    implements $CredenzialDownloadResponseCopyWith<$Res> {
  _$CredenzialDownloadResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CredenzialDownloadResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? downloadUrl = null, Object? scadenzaOre = null}) {
    return _then(
      _value.copyWith(
            downloadUrl: null == downloadUrl
                ? _value.downloadUrl
                : downloadUrl // ignore: cast_nullable_to_non_nullable
                      as String,
            scadenzaOre: null == scadenzaOre
                ? _value.scadenzaOre
                : scadenzaOre // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CredenzialDownloadResponseImplCopyWith<$Res>
    implements $CredenzialDownloadResponseCopyWith<$Res> {
  factory _$$CredenzialDownloadResponseImplCopyWith(
    _$CredenzialDownloadResponseImpl value,
    $Res Function(_$CredenzialDownloadResponseImpl) then,
  ) = __$$CredenzialDownloadResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String downloadUrl, int scadenzaOre});
}

/// @nodoc
class __$$CredenzialDownloadResponseImplCopyWithImpl<$Res>
    extends
        _$CredenzialDownloadResponseCopyWithImpl<
          $Res,
          _$CredenzialDownloadResponseImpl
        >
    implements _$$CredenzialDownloadResponseImplCopyWith<$Res> {
  __$$CredenzialDownloadResponseImplCopyWithImpl(
    _$CredenzialDownloadResponseImpl _value,
    $Res Function(_$CredenzialDownloadResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CredenzialDownloadResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? downloadUrl = null, Object? scadenzaOre = null}) {
    return _then(
      _$CredenzialDownloadResponseImpl(
        downloadUrl: null == downloadUrl
            ? _value.downloadUrl
            : downloadUrl // ignore: cast_nullable_to_non_nullable
                  as String,
        scadenzaOre: null == scadenzaOre
            ? _value.scadenzaOre
            : scadenzaOre // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CredenzialDownloadResponseImpl implements _CredenzialDownloadResponse {
  const _$CredenzialDownloadResponseImpl({
    required this.downloadUrl,
    required this.scadenzaOre,
  });

  factory _$CredenzialDownloadResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$CredenzialDownloadResponseImplFromJson(json);

  @override
  final String downloadUrl;
  @override
  final int scadenzaOre;

  @override
  String toString() {
    return 'CredenzialDownloadResponse(downloadUrl: $downloadUrl, scadenzaOre: $scadenzaOre)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CredenzialDownloadResponseImpl &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl) &&
            (identical(other.scadenzaOre, scadenzaOre) ||
                other.scadenzaOre == scadenzaOre));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, downloadUrl, scadenzaOre);

  /// Create a copy of CredenzialDownloadResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CredenzialDownloadResponseImplCopyWith<_$CredenzialDownloadResponseImpl>
  get copyWith =>
      __$$CredenzialDownloadResponseImplCopyWithImpl<
        _$CredenzialDownloadResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$CredenzialDownloadResponseImplToJson(this);
  }
}

abstract class _CredenzialDownloadResponse
    implements CredenzialDownloadResponse {
  const factory _CredenzialDownloadResponse({
    required final String downloadUrl,
    required final int scadenzaOre,
  }) = _$CredenzialDownloadResponseImpl;

  factory _CredenzialDownloadResponse.fromJson(Map<String, dynamic> json) =
      _$CredenzialDownloadResponseImpl.fromJson;

  @override
  String get downloadUrl;
  @override
  int get scadenzaOre;

  /// Create a copy of CredenzialDownloadResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CredenzialDownloadResponseImplCopyWith<_$CredenzialDownloadResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
