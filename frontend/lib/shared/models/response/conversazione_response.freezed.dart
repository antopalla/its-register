// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversazione_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ConversazioneResponse _$ConversazioneResponseFromJson(
  Map<String, dynamic> json,
) {
  return _ConversazioneResponse.fromJson(json);
}

/// @nodoc
mixin _$ConversazioneResponse {
  int get id => throw _privateConstructorUsedError;
  String get tipo => throw _privateConstructorUsedError;
  String? get nome => throw _privateConstructorUsedError;
  String get dataCreazione => throw _privateConstructorUsedError;
  String? get ultimoMessaggioTimestamp => throw _privateConstructorUsedError;
  int get creatoId => throw _privateConstructorUsedError;
  String get creatoreUsername => throw _privateConstructorUsedError;
  List<UtenteRidottoResponse> get partecipanti =>
      throw _privateConstructorUsedError;

  /// Serializes this ConversazioneResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ConversazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ConversazioneResponseCopyWith<ConversazioneResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ConversazioneResponseCopyWith<$Res> {
  factory $ConversazioneResponseCopyWith(
    ConversazioneResponse value,
    $Res Function(ConversazioneResponse) then,
  ) = _$ConversazioneResponseCopyWithImpl<$Res, ConversazioneResponse>;
  @useResult
  $Res call({
    int id,
    String tipo,
    String? nome,
    String dataCreazione,
    String? ultimoMessaggioTimestamp,
    int creatoId,
    String creatoreUsername,
    List<UtenteRidottoResponse> partecipanti,
  });
}

/// @nodoc
class _$ConversazioneResponseCopyWithImpl<
  $Res,
  $Val extends ConversazioneResponse
>
    implements $ConversazioneResponseCopyWith<$Res> {
  _$ConversazioneResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ConversazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tipo = null,
    Object? nome = freezed,
    Object? dataCreazione = null,
    Object? ultimoMessaggioTimestamp = freezed,
    Object? creatoId = null,
    Object? creatoreUsername = null,
    Object? partecipanti = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            tipo: null == tipo
                ? _value.tipo
                : tipo // ignore: cast_nullable_to_non_nullable
                      as String,
            nome: freezed == nome
                ? _value.nome
                : nome // ignore: cast_nullable_to_non_nullable
                      as String?,
            dataCreazione: null == dataCreazione
                ? _value.dataCreazione
                : dataCreazione // ignore: cast_nullable_to_non_nullable
                      as String,
            ultimoMessaggioTimestamp: freezed == ultimoMessaggioTimestamp
                ? _value.ultimoMessaggioTimestamp
                : ultimoMessaggioTimestamp // ignore: cast_nullable_to_non_nullable
                      as String?,
            creatoId: null == creatoId
                ? _value.creatoId
                : creatoId // ignore: cast_nullable_to_non_nullable
                      as int,
            creatoreUsername: null == creatoreUsername
                ? _value.creatoreUsername
                : creatoreUsername // ignore: cast_nullable_to_non_nullable
                      as String,
            partecipanti: null == partecipanti
                ? _value.partecipanti
                : partecipanti // ignore: cast_nullable_to_non_nullable
                      as List<UtenteRidottoResponse>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ConversazioneResponseImplCopyWith<$Res>
    implements $ConversazioneResponseCopyWith<$Res> {
  factory _$$ConversazioneResponseImplCopyWith(
    _$ConversazioneResponseImpl value,
    $Res Function(_$ConversazioneResponseImpl) then,
  ) = __$$ConversazioneResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String tipo,
    String? nome,
    String dataCreazione,
    String? ultimoMessaggioTimestamp,
    int creatoId,
    String creatoreUsername,
    List<UtenteRidottoResponse> partecipanti,
  });
}

/// @nodoc
class __$$ConversazioneResponseImplCopyWithImpl<$Res>
    extends
        _$ConversazioneResponseCopyWithImpl<$Res, _$ConversazioneResponseImpl>
    implements _$$ConversazioneResponseImplCopyWith<$Res> {
  __$$ConversazioneResponseImplCopyWithImpl(
    _$ConversazioneResponseImpl _value,
    $Res Function(_$ConversazioneResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ConversazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? tipo = null,
    Object? nome = freezed,
    Object? dataCreazione = null,
    Object? ultimoMessaggioTimestamp = freezed,
    Object? creatoId = null,
    Object? creatoreUsername = null,
    Object? partecipanti = null,
  }) {
    return _then(
      _$ConversazioneResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        tipo: null == tipo
            ? _value.tipo
            : tipo // ignore: cast_nullable_to_non_nullable
                  as String,
        nome: freezed == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String?,
        dataCreazione: null == dataCreazione
            ? _value.dataCreazione
            : dataCreazione // ignore: cast_nullable_to_non_nullable
                  as String,
        ultimoMessaggioTimestamp: freezed == ultimoMessaggioTimestamp
            ? _value.ultimoMessaggioTimestamp
            : ultimoMessaggioTimestamp // ignore: cast_nullable_to_non_nullable
                  as String?,
        creatoId: null == creatoId
            ? _value.creatoId
            : creatoId // ignore: cast_nullable_to_non_nullable
                  as int,
        creatoreUsername: null == creatoreUsername
            ? _value.creatoreUsername
            : creatoreUsername // ignore: cast_nullable_to_non_nullable
                  as String,
        partecipanti: null == partecipanti
            ? _value._partecipanti
            : partecipanti // ignore: cast_nullable_to_non_nullable
                  as List<UtenteRidottoResponse>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ConversazioneResponseImpl implements _ConversazioneResponse {
  const _$ConversazioneResponseImpl({
    required this.id,
    required this.tipo,
    this.nome,
    required this.dataCreazione,
    this.ultimoMessaggioTimestamp,
    required this.creatoId,
    required this.creatoreUsername,
    required final List<UtenteRidottoResponse> partecipanti,
  }) : _partecipanti = partecipanti;

  factory _$ConversazioneResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ConversazioneResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String tipo;
  @override
  final String? nome;
  @override
  final String dataCreazione;
  @override
  final String? ultimoMessaggioTimestamp;
  @override
  final int creatoId;
  @override
  final String creatoreUsername;
  final List<UtenteRidottoResponse> _partecipanti;
  @override
  List<UtenteRidottoResponse> get partecipanti {
    if (_partecipanti is EqualUnmodifiableListView) return _partecipanti;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_partecipanti);
  }

  @override
  String toString() {
    return 'ConversazioneResponse(id: $id, tipo: $tipo, nome: $nome, dataCreazione: $dataCreazione, ultimoMessaggioTimestamp: $ultimoMessaggioTimestamp, creatoId: $creatoId, creatoreUsername: $creatoreUsername, partecipanti: $partecipanti)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ConversazioneResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.tipo, tipo) || other.tipo == tipo) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.dataCreazione, dataCreazione) ||
                other.dataCreazione == dataCreazione) &&
            (identical(
                  other.ultimoMessaggioTimestamp,
                  ultimoMessaggioTimestamp,
                ) ||
                other.ultimoMessaggioTimestamp == ultimoMessaggioTimestamp) &&
            (identical(other.creatoId, creatoId) ||
                other.creatoId == creatoId) &&
            (identical(other.creatoreUsername, creatoreUsername) ||
                other.creatoreUsername == creatoreUsername) &&
            const DeepCollectionEquality().equals(
              other._partecipanti,
              _partecipanti,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    tipo,
    nome,
    dataCreazione,
    ultimoMessaggioTimestamp,
    creatoId,
    creatoreUsername,
    const DeepCollectionEquality().hash(_partecipanti),
  );

  /// Create a copy of ConversazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ConversazioneResponseImplCopyWith<_$ConversazioneResponseImpl>
  get copyWith =>
      __$$ConversazioneResponseImplCopyWithImpl<_$ConversazioneResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ConversazioneResponseImplToJson(this);
  }
}

abstract class _ConversazioneResponse implements ConversazioneResponse {
  const factory _ConversazioneResponse({
    required final int id,
    required final String tipo,
    final String? nome,
    required final String dataCreazione,
    final String? ultimoMessaggioTimestamp,
    required final int creatoId,
    required final String creatoreUsername,
    required final List<UtenteRidottoResponse> partecipanti,
  }) = _$ConversazioneResponseImpl;

  factory _ConversazioneResponse.fromJson(Map<String, dynamic> json) =
      _$ConversazioneResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get tipo;
  @override
  String? get nome;
  @override
  String get dataCreazione;
  @override
  String? get ultimoMessaggioTimestamp;
  @override
  int get creatoId;
  @override
  String get creatoreUsername;
  @override
  List<UtenteRidottoResponse> get partecipanti;

  /// Create a copy of ConversazioneResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ConversazioneResponseImplCopyWith<_$ConversazioneResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
