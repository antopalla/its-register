// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversazione_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ConversazioneRequest _$ConversazioneRequestFromJson(Map<String, dynamic> json) {
  return _ConversazioneRequest.fromJson(json);
}

/// @nodoc
mixin _$ConversazioneRequest {
  TipoConversazione get tipo => throw _privateConstructorUsedError;

  /// Nome del gruppo (obbligatorio se tipo = GRUPPO).
  String? get nome => throw _privateConstructorUsedError;

  /// IDs dei partecipanti iniziali (opzionali, aggiunti dopo la creazione).
  List<int>? get partecipantiIds => throw _privateConstructorUsedError;

  /// Serializes this ConversazioneRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConversazioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConversazioneRequestCopyWith<ConversazioneRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConversazioneRequestCopyWith<$Res> {
  factory $ConversazioneRequestCopyWith(
    ConversazioneRequest value,
    $Res Function(ConversazioneRequest) then,
  ) = _$ConversazioneRequestCopyWithImpl<$Res, ConversazioneRequest>;
  @useResult
  $Res call({TipoConversazione tipo, String? nome, List<int>? partecipantiIds});
}

/// @nodoc
class _$ConversazioneRequestCopyWithImpl<
  $Res,
  $Val extends ConversazioneRequest
>
    implements $ConversazioneRequestCopyWith<$Res> {
  _$ConversazioneRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConversazioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tipo = null,
    Object? nome = freezed,
    Object? partecipantiIds = freezed,
  }) {
    return _then(
      _value.copyWith(
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as TipoConversazione,
            nome: freezed == nome
                ? _value.nome
                : nome // ignore: cast_nullable_to_non_nullable
                      as String?,
            partecipantiIds: freezed == partecipantiIds
                ? _value.partecipantiIds
                : partecipantiIds // ignore: cast_nullable_to_non_nullable
                      as List<int>?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConversazioneRequestImplCopyWith<$Res>
    implements $ConversazioneRequestCopyWith<$Res> {
  factory _$$ConversazioneRequestImplCopyWith(
    _$ConversazioneRequestImpl value,
    $Res Function(_$ConversazioneRequestImpl) then,
  ) = __$$ConversazioneRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({TipoConversazione tipo, String? nome, List<int>? partecipantiIds});
}

/// @nodoc
class __$$ConversazioneRequestImplCopyWithImpl<$Res>
    extends _$ConversazioneRequestCopyWithImpl<$Res, _$ConversazioneRequestImpl>
    implements _$$ConversazioneRequestImplCopyWith<$Res> {
  __$$ConversazioneRequestImplCopyWithImpl(
    _$ConversazioneRequestImpl _value,
    $Res Function(_$ConversazioneRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversazioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? tipo = null,
    Object? nome = freezed,
    Object? partecipantiIds = freezed,
  }) {
    return _then(
      _$ConversazioneRequestImpl(
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as TipoConversazione,
        nome: freezed == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String?,
        partecipantiIds: freezed == partecipantiIds
            ? _value._partecipantiIds
            : partecipantiIds // ignore: cast_nullable_to_non_nullable
                  as List<int>?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConversazioneRequestImpl implements _ConversazioneRequest {
  const _$ConversazioneRequestImpl({
    required this.tipo,
    this.nome,
    final List<int>? partecipantiIds,
  }) : _partecipantiIds = partecipantiIds;

  factory _$ConversazioneRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConversazioneRequestImplFromJson(json);

  @override
  final TipoConversazione tipo;

  /// Nome del gruppo (obbligatorio se tipo = GRUPPO).
  @override
  final String? nome;

  /// IDs dei partecipanti iniziali (opzionali, aggiunti dopo la creazione).
  final List<int>? _partecipantiIds;

  /// IDs dei partecipanti iniziali (opzionali, aggiunti dopo la creazione).
  @override
  List<int>? get partecipantiIds {
    final value = _partecipantiIds;
    if (value == null) return null;
    if (_partecipantiIds is EqualUnmodifiableListView) return _partecipantiIds;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(value);
  }

  @override
  String toString() {
    return 'ConversazioneRequest(tipo: $tipo, nome: $nome, partecipantiIds: $partecipantiIds)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversazioneRequestImpl &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            const DeepCollectionEquality().equals(
              other._partecipantiIds,
              _partecipantiIds,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    tipo,
    nome,
    const DeepCollectionEquality().hash(_partecipantiIds),
  );

  /// Create a copy of ConversazioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversazioneRequestImplCopyWith<_$ConversazioneRequestImpl>
  get copyWith =>
      __$$ConversazioneRequestImplCopyWithImpl<_$ConversazioneRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConversazioneRequestImplToJson(this);
  }
}

abstract class _ConversazioneRequest implements ConversazioneRequest {
  const factory _ConversazioneRequest({
    required final TipoConversazione tipo,
    final String? nome,
    final List<int>? partecipantiIds,
  }) = _$ConversazioneRequestImpl;

  factory _ConversazioneRequest.fromJson(Map<String, dynamic> json) =
      _$ConversazioneRequestImpl.fromJson;

  @override
  TipoConversazione get tipo;

  /// Nome del gruppo (obbligatorio se tipo = GRUPPO).
  @override
  String? get nome;

  /// IDs dei partecipanti iniziali (opzionali, aggiunti dopo la creazione).
  @override
  List<int>? get partecipantiIds;

  /// Create a copy of ConversazioneRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversazioneRequestImplCopyWith<_$ConversazioneRequestImpl>
  get copyWith => throw _privateConstructorUsedError;
}
