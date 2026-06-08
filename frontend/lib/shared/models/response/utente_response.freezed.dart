// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'utente_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UtenteResponse _$UtenteResponseFromJson(Map<String, dynamic> json) {
  return _UtenteResponse.fromJson(json);
}

/// @nodoc
mixin _$UtenteResponse {
  int get id => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  String get cognome => throw _privateConstructorUsedError;
  String get ruolo => throw _privateConstructorUsedError;
  bool get attivo => throw _privateConstructorUsedError;
  bool get passwordDaModificare => throw _privateConstructorUsedError;
  String get dataCreazione => throw _privateConstructorUsedError;
  String? get cf => throw _privateConstructorUsedError;
  String? get telefono => throw _privateConstructorUsedError;
  String? get dataNascita => throw _privateConstructorUsedError;
  int? get annoCorso => throw _privateConstructorUsedError;
  String? get specializzazione => throw _privateConstructorUsedError;
  int? get aziendaId => throw _privateConstructorUsedError;
  String? get aziendaNome => throw _privateConstructorUsedError;
  String? get downloadUrl => throw _privateConstructorUsedError;
  double? get oreAssenza => throw _privateConstructorUsedError;

  /// Serializes this UtenteResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UtenteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UtenteResponseCopyWith<UtenteResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UtenteResponseCopyWith<$Res> {
  factory $UtenteResponseCopyWith(
    UtenteResponse value,
    $Res Function(UtenteResponse) then,
  ) = _$UtenteResponseCopyWithImpl<$Res, UtenteResponse>;
  @useResult
  $Res call({
    int id,
    String username,
    String email,
    String nome,
    String cognome,
    String ruolo,
    bool attivo,
    bool passwordDaModificare,
    String dataCreazione,
    String? cf,
    String? telefono,
    String? dataNascita,
    int? annoCorso,
    String? specializzazione,
    int? aziendaId,
    String? aziendaNome,
    String? downloadUrl,
    double? oreAssenza,
  });
}

/// @nodoc
class _$UtenteResponseCopyWithImpl<$Res, $Val extends UtenteResponse>
    implements $UtenteResponseCopyWith<$Res> {
  _$UtenteResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UtenteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? email = null,
    Object? nome = null,
    Object? cognome = null,
    Object? ruolo = null,
    Object? attivo = null,
    Object? passwordDaModificare = null,
    Object? dataCreazione = null,
    Object? cf = freezed,
    Object? telefono = freezed,
    Object? dataNascita = freezed,
    Object? annoCorso = freezed,
    Object? specializzazione = freezed,
    Object? aziendaId = freezed,
    Object? aziendaNome = freezed,
    Object? downloadUrl = freezed,
    Object? oreAssenza = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            username: null == username
                ? _value.username
                : username // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            nome: null == nome
                ? _value.nome
                : nome // ignore: cast_nullable_to_non_nullable
                      as String,
            cognome: null == cognome
                ? _value.cognome
                : cognome // ignore: cast_nullable_to_non_nullable
                      as String,
            ruolo: null == ruolo
                ? _value.ruolo
                : ruolo // ignore: cast_nullable_to_non_nullable
                      as String,
            attivo: null == attivo
                ? _value.attivo
                : attivo // ignore: cast_nullable_to_non_nullable
                      as bool,
            passwordDaModificare: null == passwordDaModificare
                ? _value.passwordDaModificare
                : passwordDaModificare // ignore: cast_nullable_to_non_nullable
                      as bool,
            dataCreazione: null == dataCreazione
                ? _value.dataCreazione
                : dataCreazione // ignore: cast_nullable_to_non_nullable
                      as String,
            cf: freezed == cf
                ? _value.cf
                : cf // ignore: cast_nullable_to_non_nullable
                      as String?,
            telefono: freezed == telefono
                ? _value.telefono
                : telefono // ignore: cast_nullable_to_non_nullable
                      as String?,
            dataNascita: freezed == dataNascita
                ? _value.dataNascita
                : dataNascita // ignore: cast_nullable_to_non_nullable
                      as String?,
            annoCorso: freezed == annoCorso
                ? _value.annoCorso
                : annoCorso // ignore: cast_nullable_to_non_nullable
                      as int?,
            specializzazione: freezed == specializzazione
                ? _value.specializzazione
                : specializzazione // ignore: cast_nullable_to_non_nullable
                      as String?,
            aziendaId: freezed == aziendaId
                ? _value.aziendaId
                : aziendaId // ignore: cast_nullable_to_non_nullable
                      as int?,
            aziendaNome: freezed == aziendaNome
                ? _value.aziendaNome
                : aziendaNome // ignore: cast_nullable_to_non_nullable
                      as String?,
            downloadUrl: freezed == downloadUrl
                ? _value.downloadUrl
                : downloadUrl // ignore: cast_nullable_to_non_nullable
                      as String?,
            oreAssenza: freezed == oreAssenza
                ? _value.oreAssenza
                : oreAssenza // ignore: cast_nullable_to_non_nullable
                      as double?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UtenteResponseImplCopyWith<$Res>
    implements $UtenteResponseCopyWith<$Res> {
  factory _$$UtenteResponseImplCopyWith(
    _$UtenteResponseImpl value,
    $Res Function(_$UtenteResponseImpl) then,
  ) = __$$UtenteResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String username,
    String email,
    String nome,
    String cognome,
    String ruolo,
    bool attivo,
    bool passwordDaModificare,
    String dataCreazione,
    String? cf,
    String? telefono,
    String? dataNascita,
    int? annoCorso,
    String? specializzazione,
    int? aziendaId,
    String? aziendaNome,
    String? downloadUrl,
    double? oreAssenza,
  });
}

/// @nodoc
class __$$UtenteResponseImplCopyWithImpl<$Res>
    extends _$UtenteResponseCopyWithImpl<$Res, _$UtenteResponseImpl>
    implements _$$UtenteResponseImplCopyWith<$Res> {
  __$$UtenteResponseImplCopyWithImpl(
    _$UtenteResponseImpl _value,
    $Res Function(_$UtenteResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UtenteResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? email = null,
    Object? nome = null,
    Object? cognome = null,
    Object? ruolo = null,
    Object? attivo = null,
    Object? passwordDaModificare = null,
    Object? dataCreazione = null,
    Object? cf = freezed,
    Object? telefono = freezed,
    Object? dataNascita = freezed,
    Object? annoCorso = freezed,
    Object? specializzazione = freezed,
    Object? aziendaId = freezed,
    Object? aziendaNome = freezed,
    Object? downloadUrl = freezed,
    Object? oreAssenza = freezed,
  }) {
    return _then(
      _$UtenteResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        username: null == username
            ? _value.username
            : username // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        cognome: null == cognome
            ? _value.cognome
            : cognome // ignore: cast_nullable_to_non_nullable
                  as String,
        ruolo: null == ruolo
            ? _value.ruolo
            : ruolo // ignore: cast_nullable_to_non_nullable
                  as String,
        attivo: null == attivo
            ? _value.attivo
            : attivo // ignore: cast_nullable_to_non_nullable
                  as bool,
        passwordDaModificare: null == passwordDaModificare
            ? _value.passwordDaModificare
            : passwordDaModificare // ignore: cast_nullable_to_non_nullable
                  as bool,
        dataCreazione: null == dataCreazione
            ? _value.dataCreazione
            : dataCreazione // ignore: cast_nullable_to_non_nullable
                  as String,
        cf: freezed == cf
            ? _value.cf
            : cf // ignore: cast_nullable_to_non_nullable
                  as String?,
        telefono: freezed == telefono
            ? _value.telefono
            : telefono // ignore: cast_nullable_to_non_nullable
                  as String?,
        dataNascita: freezed == dataNascita
            ? _value.dataNascita
            : dataNascita // ignore: cast_nullable_to_non_nullable
                  as String?,
        annoCorso: freezed == annoCorso
            ? _value.annoCorso
            : annoCorso // ignore: cast_nullable_to_non_nullable
                  as int?,
        specializzazione: freezed == specializzazione
            ? _value.specializzazione
            : specializzazione // ignore: cast_nullable_to_non_nullable
                  as String?,
        aziendaId: freezed == aziendaId
            ? _value.aziendaId
            : aziendaId // ignore: cast_nullable_to_non_nullable
                  as int?,
        aziendaNome: freezed == aziendaNome
            ? _value.aziendaNome
            : aziendaNome // ignore: cast_nullable_to_non_nullable
                  as String?,
        downloadUrl: freezed == downloadUrl
            ? _value.downloadUrl
            : downloadUrl // ignore: cast_nullable_to_non_nullable
                  as String?,
        oreAssenza: freezed == oreAssenza
            ? _value.oreAssenza
            : oreAssenza // ignore: cast_nullable_to_non_nullable
                  as double?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UtenteResponseImpl implements _UtenteResponse {
  const _$UtenteResponseImpl({
    required this.id,
    required this.username,
    required this.email,
    required this.nome,
    required this.cognome,
    required this.ruolo,
    required this.attivo,
    required this.passwordDaModificare,
    required this.dataCreazione,
    this.cf,
    this.telefono,
    this.dataNascita,
    this.annoCorso,
    this.specializzazione,
    this.aziendaId,
    this.aziendaNome,
    this.downloadUrl,
    this.oreAssenza,
  });

  factory _$UtenteResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UtenteResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String username;
  @override
  final String email;
  @override
  final String nome;
  @override
  final String cognome;
  @override
  final String ruolo;
  @override
  final bool attivo;
  @override
  final bool passwordDaModificare;
  @override
  final String dataCreazione;
  @override
  final String? cf;
  @override
  final String? telefono;
  @override
  final String? dataNascita;
  @override
  final int? annoCorso;
  @override
  final String? specializzazione;
  @override
  final int? aziendaId;
  @override
  final String? aziendaNome;
  @override
  final String? downloadUrl;
  @override
  final double? oreAssenza;

  @override
  String toString() {
    return 'UtenteResponse(id: $id, username: $username, email: $email, nome: $nome, cognome: $cognome, ruolo: $ruolo, attivo: $attivo, passwordDaModificare: $passwordDaModificare, dataCreazione: $dataCreazione, cf: $cf, telefono: $telefono, dataNascita: $dataNascita, annoCorso: $annoCorso, specializzazione: $specializzazione, aziendaId: $aziendaId, aziendaNome: $aziendaNome, downloadUrl: $downloadUrl, oreAssenza: $oreAssenza)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UtenteResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.ruolo, ruolo) || other.ruolo == ruolo) &&
            (identical(other.attivo, attivo) || other.attivo == attivo) &&
            (identical(other.passwordDaModificare, passwordDaModificare) ||
                other.passwordDaModificare == passwordDaModificare) &&
            (identical(other.dataCreazione, dataCreazione) ||
                other.dataCreazione == dataCreazione) &&
            (identical(other.cf, cf) || other.cf == cf) &&
            (identical(other.telefono, telefono) ||
                other.telefono == telefono) &&
            (identical(other.dataNascita, dataNascita) ||
                other.dataNascita == dataNascita) &&
            (identical(other.annoCorso, annoCorso) ||
                other.annoCorso == annoCorso) &&
            (identical(other.specializzazione, specializzazione) ||
                other.specializzazione == specializzazione) &&
            (identical(other.aziendaId, aziendaId) ||
                other.aziendaId == aziendaId) &&
            (identical(other.aziendaNome, aziendaNome) ||
                other.aziendaNome == aziendaNome) &&
            (identical(other.downloadUrl, downloadUrl) ||
                other.downloadUrl == downloadUrl) &&
            (identical(other.oreAssenza, oreAssenza) ||
                other.oreAssenza == oreAssenza));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    username,
    email,
    nome,
    cognome,
    ruolo,
    attivo,
    passwordDaModificare,
    dataCreazione,
    cf,
    telefono,
    dataNascita,
    annoCorso,
    specializzazione,
    aziendaId,
    aziendaNome,
    downloadUrl,
    oreAssenza,
  );

  /// Create a copy of UtenteResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UtenteResponseImplCopyWith<_$UtenteResponseImpl> get copyWith =>
      __$$UtenteResponseImplCopyWithImpl<_$UtenteResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UtenteResponseImplToJson(this);
  }
}

abstract class _UtenteResponse implements UtenteResponse {
  const factory _UtenteResponse({
    required final int id,
    required final String username,
    required final String email,
    required final String nome,
    required final String cognome,
    required final String ruolo,
    required final bool attivo,
    required final bool passwordDaModificare,
    required final String dataCreazione,
    final String? cf,
    final String? telefono,
    final String? dataNascita,
    final int? annoCorso,
    final String? specializzazione,
    final int? aziendaId,
    final String? aziendaNome,
    final String? downloadUrl,
    final double? oreAssenza,
  }) = _$UtenteResponseImpl;

  factory _UtenteResponse.fromJson(Map<String, dynamic> json) =
      _$UtenteResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get username;
  @override
  String get email;
  @override
  String get nome;
  @override
  String get cognome;
  @override
  String get ruolo;
  @override
  bool get attivo;
  @override
  bool get passwordDaModificare;
  @override
  String get dataCreazione;
  @override
  String? get cf;
  @override
  String? get telefono;
  @override
  String? get dataNascita;
  @override
  int? get annoCorso;
  @override
  String? get specializzazione;
  @override
  int? get aziendaId;
  @override
  String? get aziendaNome;
  @override
  String? get downloadUrl;
  @override
  double? get oreAssenza;

  /// Create a copy of UtenteResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UtenteResponseImplCopyWith<_$UtenteResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
