// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'export_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ExportRequest _$ExportRequestFromJson(Map<String, dynamic> json) {
  return _ExportRequest.fromJson(json);
}

/// @nodoc
mixin _$ExportRequest {
  TipoExport get tipo => throw _privateConstructorUsedError;
  int get edizioneId => throw _privateConstructorUsedError;
  int? get mese => throw _privateConstructorUsedError;
  int? get anno => throw _privateConstructorUsedError;

  /// Serializes this ExportRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ExportRequestCopyWith<ExportRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ExportRequestCopyWith<$Res> {
  factory $ExportRequestCopyWith(
    ExportRequest value,
    $Res Function(ExportRequest) then,
  ) = _$ExportRequestCopyWithImpl<$Res, ExportRequest>;
  @useResult
  $Res call({TipoExport tipo, int edizioneId, int? mese, int? anno});
}

/// @nodoc
class _$ExportRequestCopyWithImpl<$Res, $Val extends ExportRequest>
    implements $ExportRequestCopyWith<$Res> {
  _$ExportRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tipo = null,
    Object? edizioneId = null,
    Object? mese = freezed,
    Object? anno = freezed,
  }) {
    return _then(
      _value.copyWith(
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as TipoExport,
            edizioneId: null == edizioneId
                ? _value.edizioneId
                : edizioneId // ignore: cast_nullable_to_non_nullable
                      as int,
            mese: freezed == mese
                ? _value.mese
                : mese // ignore: cast_nullable_to_non_nullable
                      as int?,
            anno: freezed == anno
                ? _value.anno
                : anno // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ExportRequestImplCopyWith<$Res>
    implements $ExportRequestCopyWith<$Res> {
  factory _$$ExportRequestImplCopyWith(
    _$ExportRequestImpl value,
    $Res Function(_$ExportRequestImpl) then,
  ) = __$$ExportRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TipoExport tipo, int edizioneId, int? mese, int? anno});
}

/// @nodoc
class __$$ExportRequestImplCopyWithImpl<$Res>
    extends _$ExportRequestCopyWithImpl<$Res, _$ExportRequestImpl>
    implements _$$ExportRequestImplCopyWith<$Res> {
  __$$ExportRequestImplCopyWithImpl(
    _$ExportRequestImpl _value,
    $Res Function(_$ExportRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tipo = null,
    Object? edizioneId = null,
    Object? mese = freezed,
    Object? anno = freezed,
  }) {
    return _then(
      _$ExportRequestImpl(
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as TipoExport,
        edizioneId: null == edizioneId
            ? _value.edizioneId
            : edizioneId // ignore: cast_nullable_to_non_nullable
                  as int,
        mese: freezed == mese
            ? _value.mese
            : mese // ignore: cast_nullable_to_non_nullable
                  as int?,
        anno: freezed == anno
            ? _value.anno
            : anno // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ExportRequestImpl implements _ExportRequest {
  const _$ExportRequestImpl({
    required this.tipo,
    required this.edizioneId,
    this.mese,
    this.anno,
  });

  factory _$ExportRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ExportRequestImplFromJson(json);

  @override
  final TipoExport tipo;
  @override
  final int edizioneId;
  @override
  final int? mese;
  @override
  final int? anno;

  @override
  String toString() {
    return 'ExportRequest(tipo: $tipo, edizioneId: $edizioneId, mese: $mese, anno: $anno)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ExportRequestImpl &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.edizioneId, edizioneId) ||
                other.edizioneId == edizioneId) &&
            (identical(other.mese, mese) || other.mese == mese) &&
            (identical(other.anno, anno) || other.anno == anno));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, tipo, edizioneId, mese, anno);

  /// Create a copy of ExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ExportRequestImplCopyWith<_$ExportRequestImpl> get copyWith =>
      __$$ExportRequestImplCopyWithImpl<_$ExportRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ExportRequestImplToJson(this);
  }
}

abstract class _ExportRequest implements ExportRequest {
  const factory _ExportRequest({
    required final TipoExport tipo,
    required final int edizioneId,
    final int? mese,
    final int? anno,
  }) = _$ExportRequestImpl;

  factory _ExportRequest.fromJson(Map<String, dynamic> json) =
      _$ExportRequestImpl.fromJson;

  @override
  TipoExport get tipo;
  @override
  int get edizioneId;
  @override
  int? get mese;
  @override
  int? get anno;

  /// Create a copy of ExportRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ExportRequestImplCopyWith<_$ExportRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
