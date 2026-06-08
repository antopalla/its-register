// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edizione_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EdizioneResponse _$EdizioneResponseFromJson(Map<String, dynamic> json) {
  return _EdizioneResponse.fromJson(json);
}

/// @nodoc
mixin _$EdizioneResponse {
  int get id => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  String get annoAccademico => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  int? get finanziamentoId => throw _privateConstructorUsedError;
  String? get finanziamentoCodiceBando => throw _privateConstructorUsedError;

  /// Serializes this EdizioneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EdizioneResponseCopyWith<EdizioneResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EdizioneResponseCopyWith<$Res> {
  factory $EdizioneResponseCopyWith(
    EdizioneResponse value,
    $Res Function(EdizioneResponse) then,
  ) = _$EdizioneResponseCopyWithImpl<$Res, EdizioneResponse>;
  @useResult
  $Res call({
    int id,
    String nome,
    String annoAccademico,
    String stato,
    int? finanziamentoId,
    String? finanziamentoCodiceBando,
  });
}

/// @nodoc
class _$EdizioneResponseCopyWithImpl<$Res, $Val extends EdizioneResponse>
    implements $EdizioneResponseCopyWith<$Res> {
  _$EdizioneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nome = null,
    Object? annoAccademico = null,
    Object? stato = null,
    Object? finanziamentoId = freezed,
    Object? finanziamentoCodiceBando = freezed,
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
            annoAccademico: null == annoAccademico
                ? _value.annoAccademico
                : annoAccademico // ignore: cast_nullable_to_non_nullable
                      as String,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            finanziamentoId: freezed == finanziamentoId
                ? _value.finanziamentoId
                : finanziamentoId // ignore: cast_nullable_to_non_nullable
                      as int?,
            finanziamentoCodiceBando: freezed == finanziamentoCodiceBando
                ? _value.finanziamentoCodiceBando
                : finanziamentoCodiceBando // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EdizioneResponseImplCopyWith<$Res>
    implements $EdizioneResponseCopyWith<$Res> {
  factory _$$EdizioneResponseImplCopyWith(
    _$EdizioneResponseImpl value,
    $Res Function(_$EdizioneResponseImpl) then,
  ) = __$$EdizioneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String nome,
    String annoAccademico,
    String stato,
    int? finanziamentoId,
    String? finanziamentoCodiceBando,
  });
}

/// @nodoc
class __$$EdizioneResponseImplCopyWithImpl<$Res>
    extends _$EdizioneResponseCopyWithImpl<$Res, _$EdizioneResponseImpl>
    implements _$$EdizioneResponseImplCopyWith<$Res> {
  __$$EdizioneResponseImplCopyWithImpl(
    _$EdizioneResponseImpl _value,
    $Res Function(_$EdizioneResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nome = null,
    Object? annoAccademico = null,
    Object? stato = null,
    Object? finanziamentoId = freezed,
    Object? finanziamentoCodiceBando = freezed,
  }) {
    return _then(
      _$EdizioneResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        annoAccademico: null == annoAccademico
            ? _value.annoAccademico
            : annoAccademico // ignore: cast_nullable_to_non_nullable
                  as String,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        finanziamentoId: freezed == finanziamentoId
            ? _value.finanziamentoId
            : finanziamentoId // ignore: cast_nullable_to_non_nullable
                  as int?,
        finanziamentoCodiceBando: freezed == finanziamentoCodiceBando
            ? _value.finanziamentoCodiceBando
            : finanziamentoCodiceBando // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EdizioneResponseImpl implements _EdizioneResponse {
  const _$EdizioneResponseImpl({
    required this.id,
    required this.nome,
    required this.annoAccademico,
    required this.stato,
    this.finanziamentoId,
    this.finanziamentoCodiceBando,
  });

  factory _$EdizioneResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$EdizioneResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String nome;
  @override
  final String annoAccademico;
  @override
  final String stato;
  @override
  final int? finanziamentoId;
  @override
  final String? finanziamentoCodiceBando;

  @override
  String toString() {
    return 'EdizioneResponse(id: $id, nome: $nome, annoAccademico: $annoAccademico, stato: $stato, finanziamentoId: $finanziamentoId, finanziamentoCodiceBando: $finanziamentoCodiceBando)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EdizioneResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.annoAccademico, annoAccademico) ||
                other.annoAccademico == annoAccademico) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.finanziamentoId, finanziamentoId) ||
                other.finanziamentoId == finanziamentoId) &&
            (identical(
                  other.finanziamentoCodiceBando,
                  finanziamentoCodiceBando,
                ) ||
                other.finanziamentoCodiceBando == finanziamentoCodiceBando));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    nome,
    annoAccademico,
    stato,
    finanziamentoId,
    finanziamentoCodiceBando,
  );

  /// Create a copy of EdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EdizioneResponseImplCopyWith<_$EdizioneResponseImpl> get copyWith =>
      __$$EdizioneResponseImplCopyWithImpl<_$EdizioneResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EdizioneResponseImplToJson(this);
  }
}

abstract class _EdizioneResponse implements EdizioneResponse {
  const factory _EdizioneResponse({
    required final int id,
    required final String nome,
    required final String annoAccademico,
    required final String stato,
    final int? finanziamentoId,
    final String? finanziamentoCodiceBando,
  }) = _$EdizioneResponseImpl;

  factory _EdizioneResponse.fromJson(Map<String, dynamic> json) =
      _$EdizioneResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get nome;
  @override
  String get annoAccademico;
  @override
  String get stato;
  @override
  int? get finanziamentoId;
  @override
  String? get finanziamentoCodiceBando;

  /// Create a copy of EdizioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EdizioneResponseImplCopyWith<_$EdizioneResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
