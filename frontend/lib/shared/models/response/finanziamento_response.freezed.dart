// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finanziamento_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinanziamentoResponse _$FinanziamentoResponseFromJson(
  Map<String, dynamic> json,
) {
  return _FinanziamentoResponse.fromJson(json);
}

/// @nodoc
mixin _$FinanziamentoResponse {
  int get id => throw _privateConstructorUsedError;
  String get codiceBando => throw _privateConstructorUsedError;
  int get anno => throw _privateConstructorUsedError;
  double? get importo => throw _privateConstructorUsedError;
  String get ente => throw _privateConstructorUsedError;
  String? get descrizione => throw _privateConstructorUsedError;

  /// Serializes this FinanziamentoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinanziamentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanziamentoResponseCopyWith<FinanziamentoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanziamentoResponseCopyWith<$Res> {
  factory $FinanziamentoResponseCopyWith(
    FinanziamentoResponse value,
    $Res Function(FinanziamentoResponse) then,
  ) = _$FinanziamentoResponseCopyWithImpl<$Res, FinanziamentoResponse>;
  @useResult
  $Res call({
    int id,
    String codiceBando,
    int anno,
    double? importo,
    String ente,
    String? descrizione,
  });
}

/// @nodoc
class _$FinanziamentoResponseCopyWithImpl<
  $Res,
  $Val extends FinanziamentoResponse
>
    implements $FinanziamentoResponseCopyWith<$Res> {
  _$FinanziamentoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanziamentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? codiceBando = null,
    Object? anno = null,
    Object? importo = freezed,
    Object? ente = null,
    Object? descrizione = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            codiceBando: null == codiceBando
                ? _value.codiceBando
                : codiceBando // ignore: cast_nullable_to_non_nullable
                      as String,
            anno: null == anno
                ? _value.anno
                : anno // ignore: cast_nullable_to_non_nullable
                      as int,
            importo: freezed == importo
                ? _value.importo
                : importo // ignore: cast_nullable_to_non_nullable
                      as double?,
            ente: null == ente
                ? _value.ente
                : ente // ignore: cast_nullable_to_non_nullable
                      as String,
            descrizione: freezed == descrizione
                ? _value.descrizione
                : descrizione // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$FinanziamentoResponseImplCopyWith<$Res>
    implements $FinanziamentoResponseCopyWith<$Res> {
  factory _$$FinanziamentoResponseImplCopyWith(
    _$FinanziamentoResponseImpl value,
    $Res Function(_$FinanziamentoResponseImpl) then,
  ) = __$$FinanziamentoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String codiceBando,
    int anno,
    double? importo,
    String ente,
    String? descrizione,
  });
}

/// @nodoc
class __$$FinanziamentoResponseImplCopyWithImpl<$Res>
    extends
        _$FinanziamentoResponseCopyWithImpl<$Res, _$FinanziamentoResponseImpl>
    implements _$$FinanziamentoResponseImplCopyWith<$Res> {
  __$$FinanziamentoResponseImplCopyWithImpl(
    _$FinanziamentoResponseImpl _value,
    $Res Function(_$FinanziamentoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanziamentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? codiceBando = null,
    Object? anno = null,
    Object? importo = freezed,
    Object? ente = null,
    Object? descrizione = freezed,
  }) {
    return _then(
      _$FinanziamentoResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        codiceBando: null == codiceBando
            ? _value.codiceBando
            : codiceBando // ignore: cast_nullable_to_non_nullable
                  as String,
        anno: null == anno
            ? _value.anno
            : anno // ignore: cast_nullable_to_non_nullable
                  as int,
        importo: freezed == importo
            ? _value.importo
            : importo // ignore: cast_nullable_to_non_nullable
                  as double?,
        ente: null == ente
            ? _value.ente
            : ente // ignore: cast_nullable_to_non_nullable
                  as String,
        descrizione: freezed == descrizione
            ? _value.descrizione
            : descrizione // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$FinanziamentoResponseImpl implements _FinanziamentoResponse {
  const _$FinanziamentoResponseImpl({
    required this.id,
    required this.codiceBando,
    required this.anno,
    this.importo,
    required this.ente,
    this.descrizione,
  });

  factory _$FinanziamentoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinanziamentoResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String codiceBando;
  @override
  final int anno;
  @override
  final double? importo;
  @override
  final String ente;
  @override
  final String? descrizione;

  @override
  String toString() {
    return 'FinanziamentoResponse(id: $id, codiceBando: $codiceBando, anno: $anno, importo: $importo, ente: $ente, descrizione: $descrizione)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanziamentoResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.codiceBando, codiceBando) ||
                other.codiceBando == codiceBando) &&
            (identical(other.anno, anno) || other.anno == anno) &&
            (identical(other.importo, importo) || other.importo == importo) &&
            (identical(other.ente, ente) || other.ente == ente) &&
            (identical(other.descrizione, descrizione) ||
                other.descrizione == descrizione));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    codiceBando,
    anno,
    importo,
    ente,
    descrizione,
  );

  /// Create a copy of FinanziamentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanziamentoResponseImplCopyWith<_$FinanziamentoResponseImpl>
  get copyWith =>
      __$$FinanziamentoResponseImplCopyWithImpl<_$FinanziamentoResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinanziamentoResponseImplToJson(this);
  }
}

abstract class _FinanziamentoResponse implements FinanziamentoResponse {
  const factory _FinanziamentoResponse({
    required final int id,
    required final String codiceBando,
    required final int anno,
    final double? importo,
    required final String ente,
    final String? descrizione,
  }) = _$FinanziamentoResponseImpl;

  factory _FinanziamentoResponse.fromJson(Map<String, dynamic> json) =
      _$FinanziamentoResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get codiceBando;
  @override
  int get anno;
  @override
  double? get importo;
  @override
  String get ente;
  @override
  String? get descrizione;

  /// Create a copy of FinanziamentoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanziamentoResponseImplCopyWith<_$FinanziamentoResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
