// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'edizione_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

EdizioneRequest _$EdizioneRequestFromJson(Map<String, dynamic> json) {
  return _EdizioneRequest.fromJson(json);
}

/// @nodoc
mixin _$EdizioneRequest {
  String get nome => throw _privateConstructorUsedError;
  String get annoAccademico => throw _privateConstructorUsedError;
  StatoEdizione get stato => throw _privateConstructorUsedError;
  int? get finanziamentoId => throw _privateConstructorUsedError;

  /// Serializes this EdizioneRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of EdizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $EdizioneRequestCopyWith<EdizioneRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $EdizioneRequestCopyWith<$Res> {
  factory $EdizioneRequestCopyWith(
    EdizioneRequest value,
    $Res Function(EdizioneRequest) then,
  ) = _$EdizioneRequestCopyWithImpl<$Res, EdizioneRequest>;
  @useResult
  $Res call({
    String nome,
    String annoAccademico,
    StatoEdizione stato,
    int? finanziamentoId,
  });
}

/// @nodoc
class _$EdizioneRequestCopyWithImpl<$Res, $Val extends EdizioneRequest>
    implements $EdizioneRequestCopyWith<$Res> {
  _$EdizioneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of EdizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? annoAccademico = null,
    Object? stato = null,
    Object? finanziamentoId = freezed,
  }) {
    return _then(
      _value.copyWith(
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
                      as StatoEdizione,
            finanziamentoId: freezed == finanziamentoId
                ? _value.finanziamentoId
                : finanziamentoId // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$EdizioneRequestImplCopyWith<$Res>
    implements $EdizioneRequestCopyWith<$Res> {
  factory _$$EdizioneRequestImplCopyWith(
    _$EdizioneRequestImpl value,
    $Res Function(_$EdizioneRequestImpl) then,
  ) = __$$EdizioneRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String nome,
    String annoAccademico,
    StatoEdizione stato,
    int? finanziamentoId,
  });
}

/// @nodoc
class __$$EdizioneRequestImplCopyWithImpl<$Res>
    extends _$EdizioneRequestCopyWithImpl<$Res, _$EdizioneRequestImpl>
    implements _$$EdizioneRequestImplCopyWith<$Res> {
  __$$EdizioneRequestImplCopyWithImpl(
    _$EdizioneRequestImpl _value,
    $Res Function(_$EdizioneRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of EdizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? annoAccademico = null,
    Object? stato = null,
    Object? finanziamentoId = freezed,
  }) {
    return _then(
      _$EdizioneRequestImpl(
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
                  as StatoEdizione,
        finanziamentoId: freezed == finanziamentoId
            ? _value.finanziamentoId
            : finanziamentoId // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$EdizioneRequestImpl implements _EdizioneRequest {
  const _$EdizioneRequestImpl({
    required this.nome,
    required this.annoAccademico,
    required this.stato,
    this.finanziamentoId,
  });

  factory _$EdizioneRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$EdizioneRequestImplFromJson(json);

  @override
  final String nome;
  @override
  final String annoAccademico;
  @override
  final StatoEdizione stato;
  @override
  final int? finanziamentoId;

  @override
  String toString() {
    return 'EdizioneRequest(nome: $nome, annoAccademico: $annoAccademico, stato: $stato, finanziamentoId: $finanziamentoId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$EdizioneRequestImpl &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.annoAccademico, annoAccademico) ||
                other.annoAccademico == annoAccademico) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.finanziamentoId, finanziamentoId) ||
                other.finanziamentoId == finanziamentoId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, nome, annoAccademico, stato, finanziamentoId);

  /// Create a copy of EdizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$EdizioneRequestImplCopyWith<_$EdizioneRequestImpl> get copyWith =>
      __$$EdizioneRequestImplCopyWithImpl<_$EdizioneRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$EdizioneRequestImplToJson(this);
  }
}

abstract class _EdizioneRequest implements EdizioneRequest {
  const factory _EdizioneRequest({
    required final String nome,
    required final String annoAccademico,
    required final StatoEdizione stato,
    final int? finanziamentoId,
  }) = _$EdizioneRequestImpl;

  factory _EdizioneRequest.fromJson(Map<String, dynamic> json) =
      _$EdizioneRequestImpl.fromJson;

  @override
  String get nome;
  @override
  String get annoAccademico;
  @override
  StatoEdizione get stato;
  @override
  int? get finanziamentoId;

  /// Create a copy of EdizioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$EdizioneRequestImplCopyWith<_$EdizioneRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
