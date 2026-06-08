// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'finanziamento_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

FinanziamentoRequest _$FinanziamentoRequestFromJson(Map<String, dynamic> json) {
  return _FinanziamentoRequest.fromJson(json);
}

/// @nodoc
mixin _$FinanziamentoRequest {
  String get codiceBando => throw _privateConstructorUsedError;
  int get anno => throw _privateConstructorUsedError;
  double? get importo => throw _privateConstructorUsedError;
  EnteFinanziamento get ente => throw _privateConstructorUsedError;
  String? get descrizione => throw _privateConstructorUsedError;

  /// Serializes this FinanziamentoRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of FinanziamentoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $FinanziamentoRequestCopyWith<FinanziamentoRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $FinanziamentoRequestCopyWith<$Res> {
  factory $FinanziamentoRequestCopyWith(
    FinanziamentoRequest value,
    $Res Function(FinanziamentoRequest) then,
  ) = _$FinanziamentoRequestCopyWithImpl<$Res, FinanziamentoRequest>;
  @useResult
  $Res call({
    String codiceBando,
    int anno,
    double? importo,
    EnteFinanziamento ente,
    String? descrizione,
  });
}

/// @nodoc
class _$FinanziamentoRequestCopyWithImpl<
  $Res,
  $Val extends FinanziamentoRequest
>
    implements $FinanziamentoRequestCopyWith<$Res> {
  _$FinanziamentoRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of FinanziamentoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? codiceBando = null,
    Object? anno = null,
    Object? importo = freezed,
    Object? ente = null,
    Object? descrizione = freezed,
  }) {
    return _then(
      _value.copyWith(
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
                      as EnteFinanziamento,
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
abstract class _$$FinanziamentoRequestImplCopyWith<$Res>
    implements $FinanziamentoRequestCopyWith<$Res> {
  factory _$$FinanziamentoRequestImplCopyWith(
    _$FinanziamentoRequestImpl value,
    $Res Function(_$FinanziamentoRequestImpl) then,
  ) = __$$FinanziamentoRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String codiceBando,
    int anno,
    double? importo,
    EnteFinanziamento ente,
    String? descrizione,
  });
}

/// @nodoc
class __$$FinanziamentoRequestImplCopyWithImpl<$Res>
    extends _$FinanziamentoRequestCopyWithImpl<$Res, _$FinanziamentoRequestImpl>
    implements _$$FinanziamentoRequestImplCopyWith<$Res> {
  __$$FinanziamentoRequestImplCopyWithImpl(
    _$FinanziamentoRequestImpl _value,
    $Res Function(_$FinanziamentoRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of FinanziamentoRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? codiceBando = null,
    Object? anno = null,
    Object? importo = freezed,
    Object? ente = null,
    Object? descrizione = freezed,
  }) {
    return _then(
      _$FinanziamentoRequestImpl(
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
                  as EnteFinanziamento,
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
class _$FinanziamentoRequestImpl implements _FinanziamentoRequest {
  const _$FinanziamentoRequestImpl({
    required this.codiceBando,
    required this.anno,
    this.importo,
    required this.ente,
    this.descrizione,
  });

  factory _$FinanziamentoRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$FinanziamentoRequestImplFromJson(json);

  @override
  final String codiceBando;
  @override
  final int anno;
  @override
  final double? importo;
  @override
  final EnteFinanziamento ente;
  @override
  final String? descrizione;

  @override
  String toString() {
    return 'FinanziamentoRequest(codiceBando: $codiceBando, anno: $anno, importo: $importo, ente: $ente, descrizione: $descrizione)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$FinanziamentoRequestImpl &&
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
  int get hashCode =>
      Object.hash(runtimeType, codiceBando, anno, importo, ente, descrizione);

  /// Create a copy of FinanziamentoRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$FinanziamentoRequestImplCopyWith<_$FinanziamentoRequestImpl>
  get copyWith =>
      __$$FinanziamentoRequestImplCopyWithImpl<_$FinanziamentoRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$FinanziamentoRequestImplToJson(this);
  }
}

abstract class _FinanziamentoRequest implements FinanziamentoRequest {
  const factory _FinanziamentoRequest({
    required final String codiceBando,
    required final int anno,
    final double? importo,
    required final EnteFinanziamento ente,
    final String? descrizione,
  }) = _$FinanziamentoRequestImpl;

  factory _FinanziamentoRequest.fromJson(Map<String, dynamic> json) =
      _$FinanziamentoRequestImpl.fromJson;

  @override
  String get codiceBando;
  @override
  int get anno;
  @override
  double? get importo;
  @override
  EnteFinanziamento get ente;
  @override
  String? get descrizione;

  /// Create a copy of FinanziamentoRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$FinanziamentoRequestImplCopyWith<_$FinanziamentoRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
