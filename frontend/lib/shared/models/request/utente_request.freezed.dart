// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'utente_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UtenteRequest _$UtenteRequestFromJson(Map<String, dynamic> json) {
  return _UtenteRequest.fromJson(json);
}

/// @nodoc
mixin _$UtenteRequest {
  String get nome => throw _privateConstructorUsedError;
  String get cognome => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  Ruolo get ruolo => throw _privateConstructorUsedError;
  String? get cf => throw _privateConstructorUsedError;
  String? get telefono => throw _privateConstructorUsedError;

  /// Data di nascita in formato ISO 8601 date (YYYY-MM-DD)
  String? get dataNascita => throw _privateConstructorUsedError;
  int? get annoCorso => throw _privateConstructorUsedError;
  String? get specializzazione => throw _privateConstructorUsedError;
  int? get aziendaId => throw _privateConstructorUsedError;

  /// Serializes this UtenteRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UtenteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UtenteRequestCopyWith<UtenteRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UtenteRequestCopyWith<$Res> {
  factory $UtenteRequestCopyWith(
    UtenteRequest value,
    $Res Function(UtenteRequest) then,
  ) = _$UtenteRequestCopyWithImpl<$Res, UtenteRequest>;
  @useResult
  $Res call({
    String nome,
    String cognome,
    String email,
    Ruolo ruolo,
    String? cf,
    String? telefono,
    String? dataNascita,
    int? annoCorso,
    String? specializzazione,
    int? aziendaId,
  });
}

/// @nodoc
class _$UtenteRequestCopyWithImpl<$Res, $Val extends UtenteRequest>
    implements $UtenteRequestCopyWith<$Res> {
  _$UtenteRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UtenteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? cognome = null,
    Object? email = null,
    Object? ruolo = null,
    Object? cf = freezed,
    Object? telefono = freezed,
    Object? dataNascita = freezed,
    Object? annoCorso = freezed,
    Object? specializzazione = freezed,
    Object? aziendaId = freezed,
  }) {
    return _then(
      _value.copyWith(
            nome: null == nome
                ? _value.nome
                : nome // ignore: cast_nullable_to_non_nullable
                      as String,
            cognome: null == cognome
                ? _value.cognome
                : cognome // ignore: cast_nullable_to_non_nullable
                      as String,
            email: null == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String,
            ruolo: null == ruolo
                ? _value.ruolo
                : ruolo // ignore: cast_nullable_to_non_nullable
                      as Ruolo,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UtenteRequestImplCopyWith<$Res>
    implements $UtenteRequestCopyWith<$Res> {
  factory _$$UtenteRequestImplCopyWith(
    _$UtenteRequestImpl value,
    $Res Function(_$UtenteRequestImpl) then,
  ) = __$$UtenteRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String nome,
    String cognome,
    String email,
    Ruolo ruolo,
    String? cf,
    String? telefono,
    String? dataNascita,
    int? annoCorso,
    String? specializzazione,
    int? aziendaId,
  });
}

/// @nodoc
class __$$UtenteRequestImplCopyWithImpl<$Res>
    extends _$UtenteRequestCopyWithImpl<$Res, _$UtenteRequestImpl>
    implements _$$UtenteRequestImplCopyWith<$Res> {
  __$$UtenteRequestImplCopyWithImpl(
    _$UtenteRequestImpl _value,
    $Res Function(_$UtenteRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UtenteRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? cognome = null,
    Object? email = null,
    Object? ruolo = null,
    Object? cf = freezed,
    Object? telefono = freezed,
    Object? dataNascita = freezed,
    Object? annoCorso = freezed,
    Object? specializzazione = freezed,
    Object? aziendaId = freezed,
  }) {
    return _then(
      _$UtenteRequestImpl(
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        cognome: null == cognome
            ? _value.cognome
            : cognome // ignore: cast_nullable_to_non_nullable
                  as String,
        email: null == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String,
        ruolo: null == ruolo
            ? _value.ruolo
            : ruolo // ignore: cast_nullable_to_non_nullable
                  as Ruolo,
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UtenteRequestImpl implements _UtenteRequest {
  const _$UtenteRequestImpl({
    required this.nome,
    required this.cognome,
    required this.email,
    required this.ruolo,
    this.cf,
    this.telefono,
    this.dataNascita,
    this.annoCorso,
    this.specializzazione,
    this.aziendaId,
  });

  factory _$UtenteRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$UtenteRequestImplFromJson(json);

  @override
  final String nome;
  @override
  final String cognome;
  @override
  final String email;
  @override
  final Ruolo ruolo;
  @override
  final String? cf;
  @override
  final String? telefono;

  /// Data di nascita in formato ISO 8601 date (YYYY-MM-DD)
  @override
  final String? dataNascita;
  @override
  final int? annoCorso;
  @override
  final String? specializzazione;
  @override
  final int? aziendaId;

  @override
  String toString() {
    return 'UtenteRequest(nome: $nome, cognome: $cognome, email: $email, ruolo: $ruolo, cf: $cf, telefono: $telefono, dataNascita: $dataNascita, annoCorso: $annoCorso, specializzazione: $specializzazione, aziendaId: $aziendaId)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UtenteRequestImpl &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.ruolo, ruolo) || other.ruolo == ruolo) &&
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
                other.aziendaId == aziendaId));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    nome,
    cognome,
    email,
    ruolo,
    cf,
    telefono,
    dataNascita,
    annoCorso,
    specializzazione,
    aziendaId,
  );

  /// Create a copy of UtenteRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UtenteRequestImplCopyWith<_$UtenteRequestImpl> get copyWith =>
      __$$UtenteRequestImplCopyWithImpl<_$UtenteRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$UtenteRequestImplToJson(this);
  }
}

abstract class _UtenteRequest implements UtenteRequest {
  const factory _UtenteRequest({
    required final String nome,
    required final String cognome,
    required final String email,
    required final Ruolo ruolo,
    final String? cf,
    final String? telefono,
    final String? dataNascita,
    final int? annoCorso,
    final String? specializzazione,
    final int? aziendaId,
  }) = _$UtenteRequestImpl;

  factory _UtenteRequest.fromJson(Map<String, dynamic> json) =
      _$UtenteRequestImpl.fromJson;

  @override
  String get nome;
  @override
  String get cognome;
  @override
  String get email;
  @override
  Ruolo get ruolo;
  @override
  String? get cf;
  @override
  String? get telefono;

  /// Data di nascita in formato ISO 8601 date (YYYY-MM-DD)
  @override
  String? get dataNascita;
  @override
  int? get annoCorso;
  @override
  String? get specializzazione;
  @override
  int? get aziendaId;

  /// Create a copy of UtenteRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UtenteRequestImplCopyWith<_$UtenteRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
