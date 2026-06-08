// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_result_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ImportResultResponse _$ImportResultResponseFromJson(Map<String, dynamic> json) {
  return _ImportResultResponse.fromJson(json);
}

/// @nodoc
mixin _$ImportResultResponse {
  int get totaleRighe => throw _privateConstructorUsedError;
  int get importati => throw _privateConstructorUsedError;
  List<ImportErrorDetail> get errori => throw _privateConstructorUsedError;
  List<ImportWarningDetail> get avvertimenti =>
      throw _privateConstructorUsedError;
  String? get zipUrlPersonale => throw _privateConstructorUsedError;
  String? get zipUrlStudenti => throw _privateConstructorUsedError;

  /// Serializes this ImportResultResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportResultResponseCopyWith<ImportResultResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportResultResponseCopyWith<$Res> {
  factory $ImportResultResponseCopyWith(
    ImportResultResponse value,
    $Res Function(ImportResultResponse) then,
  ) = _$ImportResultResponseCopyWithImpl<$Res, ImportResultResponse>;
  @useResult
  $Res call({
    int totaleRighe,
    int importati,
    List<ImportErrorDetail> errori,
    List<ImportWarningDetail> avvertimenti,
    String? zipUrlPersonale,
    String? zipUrlStudenti,
  });
}

/// @nodoc
class _$ImportResultResponseCopyWithImpl<
  $Res,
  $Val extends ImportResultResponse
>
    implements $ImportResultResponseCopyWith<$Res> {
  _$ImportResultResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totaleRighe = null,
    Object? importati = null,
    Object? errori = null,
    Object? avvertimenti = null,
    Object? zipUrlPersonale = freezed,
    Object? zipUrlStudenti = freezed,
  }) {
    return _then(
      _value.copyWith(
            totaleRighe: null == totaleRighe
                ? _value.totaleRighe
                : totaleRighe // ignore: cast_nullable_to_non_nullable
                      as int,
            importati: null == importati
                ? _value.importati
                : importati // ignore: cast_nullable_to_non_nullable
                      as int,
            errori: null == errori
                ? _value.errori
                : errori // ignore: cast_nullable_to_non_nullable
                      as List<ImportErrorDetail>,
            avvertimenti: null == avvertimenti
                ? _value.avvertimenti
                : avvertimenti // ignore: cast_nullable_to_non_nullable
                      as List<ImportWarningDetail>,
            zipUrlPersonale: freezed == zipUrlPersonale
                ? _value.zipUrlPersonale
                : zipUrlPersonale // ignore: cast_nullable_to_non_nullable
                      as String?,
            zipUrlStudenti: freezed == zipUrlStudenti
                ? _value.zipUrlStudenti
                : zipUrlStudenti // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportResultResponseImplCopyWith<$Res>
    implements $ImportResultResponseCopyWith<$Res> {
  factory _$$ImportResultResponseImplCopyWith(
    _$ImportResultResponseImpl value,
    $Res Function(_$ImportResultResponseImpl) then,
  ) = __$$ImportResultResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int totaleRighe,
    int importati,
    List<ImportErrorDetail> errori,
    List<ImportWarningDetail> avvertimenti,
    String? zipUrlPersonale,
    String? zipUrlStudenti,
  });
}

/// @nodoc
class __$$ImportResultResponseImplCopyWithImpl<$Res>
    extends _$ImportResultResponseCopyWithImpl<$Res, _$ImportResultResponseImpl>
    implements _$$ImportResultResponseImplCopyWith<$Res> {
  __$$ImportResultResponseImplCopyWithImpl(
    _$ImportResultResponseImpl _value,
    $Res Function(_$ImportResultResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? totaleRighe = null,
    Object? importati = null,
    Object? errori = null,
    Object? avvertimenti = null,
    Object? zipUrlPersonale = freezed,
    Object? zipUrlStudenti = freezed,
  }) {
    return _then(
      _$ImportResultResponseImpl(
        totaleRighe: null == totaleRighe
            ? _value.totaleRighe
            : totaleRighe // ignore: cast_nullable_to_non_nullable
                  as int,
        importati: null == importati
            ? _value.importati
            : importati // ignore: cast_nullable_to_non_nullable
                  as int,
        errori: null == errori
            ? _value._errori
            : errori // ignore: cast_nullable_to_non_nullable
                  as List<ImportErrorDetail>,
        avvertimenti: null == avvertimenti
            ? _value._avvertimenti
            : avvertimenti // ignore: cast_nullable_to_non_nullable
                  as List<ImportWarningDetail>,
        zipUrlPersonale: freezed == zipUrlPersonale
            ? _value.zipUrlPersonale
            : zipUrlPersonale // ignore: cast_nullable_to_non_nullable
                  as String?,
        zipUrlStudenti: freezed == zipUrlStudenti
            ? _value.zipUrlStudenti
            : zipUrlStudenti // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportResultResponseImpl implements _ImportResultResponse {
  const _$ImportResultResponseImpl({
    required this.totaleRighe,
    required this.importati,
    required final List<ImportErrorDetail> errori,
    final List<ImportWarningDetail> avvertimenti = const [],
    this.zipUrlPersonale,
    this.zipUrlStudenti,
  }) : _errori = errori,
       _avvertimenti = avvertimenti;

  factory _$ImportResultResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportResultResponseImplFromJson(json);

  @override
  final int totaleRighe;
  @override
  final int importati;
  final List<ImportErrorDetail> _errori;
  @override
  List<ImportErrorDetail> get errori {
    if (_errori is EqualUnmodifiableListView) return _errori;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_errori);
  }

  final List<ImportWarningDetail> _avvertimenti;
  @override
  @JsonKey()
  List<ImportWarningDetail> get avvertimenti {
    if (_avvertimenti is EqualUnmodifiableListView) return _avvertimenti;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_avvertimenti);
  }

  @override
  final String? zipUrlPersonale;
  @override
  final String? zipUrlStudenti;

  @override
  String toString() {
    return 'ImportResultResponse(totaleRighe: $totaleRighe, importati: $importati, errori: $errori, avvertimenti: $avvertimenti, zipUrlPersonale: $zipUrlPersonale, zipUrlStudenti: $zipUrlStudenti)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportResultResponseImpl &&
            (identical(other.totaleRighe, totaleRighe) ||
                other.totaleRighe == totaleRighe) &&
            (identical(other.importati, importati) ||
                other.importati == importati) &&
            const DeepCollectionEquality().equals(other._errori, _errori) &&
            const DeepCollectionEquality().equals(
              other._avvertimenti,
              _avvertimenti,
            ) &&
            (identical(other.zipUrlPersonale, zipUrlPersonale) ||
                other.zipUrlPersonale == zipUrlPersonale) &&
            (identical(other.zipUrlStudenti, zipUrlStudenti) ||
                other.zipUrlStudenti == zipUrlStudenti));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    totaleRighe,
    importati,
    const DeepCollectionEquality().hash(_errori),
    const DeepCollectionEquality().hash(_avvertimenti),
    zipUrlPersonale,
    zipUrlStudenti,
  );

  /// Create a copy of ImportResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportResultResponseImplCopyWith<_$ImportResultResponseImpl>
  get copyWith =>
      __$$ImportResultResponseImplCopyWithImpl<_$ImportResultResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportResultResponseImplToJson(this);
  }
}

abstract class _ImportResultResponse implements ImportResultResponse {
  const factory _ImportResultResponse({
    required final int totaleRighe,
    required final int importati,
    required final List<ImportErrorDetail> errori,
    final List<ImportWarningDetail> avvertimenti,
    final String? zipUrlPersonale,
    final String? zipUrlStudenti,
  }) = _$ImportResultResponseImpl;

  factory _ImportResultResponse.fromJson(Map<String, dynamic> json) =
      _$ImportResultResponseImpl.fromJson;

  @override
  int get totaleRighe;
  @override
  int get importati;
  @override
  List<ImportErrorDetail> get errori;
  @override
  List<ImportWarningDetail> get avvertimenti;
  @override
  String? get zipUrlPersonale;
  @override
  String? get zipUrlStudenti;

  /// Create a copy of ImportResultResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportResultResponseImplCopyWith<_$ImportResultResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
