// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'documento_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DocumentoResponse _$DocumentoResponseFromJson(Map<String, dynamic> json) {
  return _DocumentoResponse.fromJson(json);
}

/// @nodoc
mixin _$DocumentoResponse {
  int get id => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  String get mimeType => throw _privateConstructorUsedError;
  int get dimensione => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  int? get lezioneId => throw _privateConstructorUsedError;
  int? get moduloId => throw _privateConstructorUsedError;

  /// Serializes this DocumentoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocumentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocumentoResponseCopyWith<DocumentoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocumentoResponseCopyWith<$Res> {
  factory $DocumentoResponseCopyWith(
    DocumentoResponse value,
    $Res Function(DocumentoResponse) then,
  ) = _$DocumentoResponseCopyWithImpl<$Res, DocumentoResponse>;
  @useResult
  $Res call({
    int id,
    String nome,
    String mimeType,
    int dimensione,
    String stato,
    int? lezioneId,
    int? moduloId,
  });
}

/// @nodoc
class _$DocumentoResponseCopyWithImpl<$Res, $Val extends DocumentoResponse>
    implements $DocumentoResponseCopyWith<$Res> {
  _$DocumentoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocumentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nome = null,
    Object? mimeType = null,
    Object? dimensione = null,
    Object? stato = null,
    Object? lezioneId = freezed,
    Object? moduloId = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            nome: null == nome
                ? _value.nome
                : nome // ignore: cast_nullable_to_non_nullable
                      as String,
            mimeType: null == mimeType
                ? _value.mimeType
                : mimeType // ignore: cast_nullable_to_non_nullable
                      as String,
            dimensione: null == dimensione
                ? _value.dimensione
                : dimensione // ignore: cast_nullable_to_non_nullable
                      as int,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            lezioneId: freezed == lezioneId
                ? _value.lezioneId
                : lezioneId // ignore: cast_nullable_to_non_nullable
                      as int?,
            moduloId: freezed == moduloId
                ? _value.moduloId
                : moduloId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DocumentoResponseImplCopyWith<$Res>
    implements $DocumentoResponseCopyWith<$Res> {
  factory _$$DocumentoResponseImplCopyWith(
    _$DocumentoResponseImpl value,
    $Res Function(_$DocumentoResponseImpl) then,
  ) = __$$DocumentoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String nome,
    String mimeType,
    int dimensione,
    String stato,
    int? lezioneId,
    int? moduloId,
  });
}

/// @nodoc
class __$$DocumentoResponseImplCopyWithImpl<$Res>
    extends _$DocumentoResponseCopyWithImpl<$Res, _$DocumentoResponseImpl>
    implements _$$DocumentoResponseImplCopyWith<$Res> {
  __$$DocumentoResponseImplCopyWithImpl(
    _$DocumentoResponseImpl _value,
    $Res Function(_$DocumentoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocumentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nome = null,
    Object? mimeType = null,
    Object? dimensione = null,
    Object? stato = null,
    Object? lezioneId = freezed,
    Object? moduloId = freezed,
  }) {
    return _then(
      _$DocumentoResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        mimeType: null == mimeType
            ? _value.mimeType
            : mimeType // ignore: cast_nullable_to_non_nullable
                  as String,
        dimensione: null == dimensione
            ? _value.dimensione
            : dimensione // ignore: cast_nullable_to_non_nullable
                  as int,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        lezioneId: freezed == lezioneId
            ? _value.lezioneId
            : lezioneId // ignore: cast_nullable_to_non_nullable
                  as int?,
        moduloId: freezed == moduloId
            ? _value.moduloId
            : moduloId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocumentoResponseImpl implements _DocumentoResponse {
  const _$DocumentoResponseImpl({
    required this.id,
    required this.nome,
    required this.mimeType,
    required this.dimensione,
    required this.stato,
    this.lezioneId,
    this.moduloId,
  });

  factory _$DocumentoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$DocumentoResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String nome;
  @override
  final String mimeType;
  @override
  final int dimensione;
  @override
  final String stato;
  @override
  final int? lezioneId;
  @override
  final int? moduloId;

  @override
  String toString() {
    return 'DocumentoResponse(id: $id, nome: $nome, mimeType: $mimeType, dimensione: $dimensione, stato: $stato, lezioneId: $lezioneId, moduloId: $moduloId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocumentoResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.mimeType, mimeType) ||
                other.mimeType == mimeType) &&
            (identical(other.dimensione, dimensione) ||
                other.dimensione == dimensione) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.lezioneId, lezioneId) ||
                other.lezioneId == lezioneId) &&
            (identical(other.moduloId, moduloId) ||
                other.moduloId == moduloId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    nome,
    mimeType,
    dimensione,
    stato,
    lezioneId,
    moduloId,
  );

  /// Create a copy of DocumentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocumentoResponseImplCopyWith<_$DocumentoResponseImpl> get copyWith =>
      __$$DocumentoResponseImplCopyWithImpl<_$DocumentoResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$DocumentoResponseImplToJson(this);
  }
}

abstract class _DocumentoResponse implements DocumentoResponse {
  const factory _DocumentoResponse({
    required final int id,
    required final String nome,
    required final String mimeType,
    required final int dimensione,
    required final String stato,
    final int? lezioneId,
    final int? moduloId,
  }) = _$DocumentoResponseImpl;

  factory _DocumentoResponse.fromJson(Map<String, dynamic> json) =
      _$DocumentoResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get nome;
  @override
  String get mimeType;
  @override
  int get dimensione;
  @override
  String get stato;
  @override
  int? get lezioneId;
  @override
  int? get moduloId;

  /// Create a copy of DocumentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocumentoResponseImplCopyWith<_$DocumentoResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
