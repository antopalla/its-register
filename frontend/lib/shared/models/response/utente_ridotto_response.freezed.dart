// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'utente_ridotto_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

UtenteRidottoResponse _$UtenteRidottoResponseFromJson(
  Map<String, dynamic> json,
) {
  return _UtenteRidottoResponse.fromJson(json);
}

/// @nodoc
mixin _$UtenteRidottoResponse {
  int get id => throw _privateConstructorUsedError;
  String get username => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  String get cognome => throw _privateConstructorUsedError;
  String get ruolo => throw _privateConstructorUsedError;

  /// Serializes this UtenteRidottoResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of UtenteRidottoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $UtenteRidottoResponseCopyWith<UtenteRidottoResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $UtenteRidottoResponseCopyWith<$Res> {
  factory $UtenteRidottoResponseCopyWith(
    UtenteRidottoResponse value,
    $Res Function(UtenteRidottoResponse) then,
  ) = _$UtenteRidottoResponseCopyWithImpl<$Res, UtenteRidottoResponse>;
  @useResult
  $Res call({
    int id,
    String username,
    String nome,
    String cognome,
    String ruolo,
  });
}

/// @nodoc
class _$UtenteRidottoResponseCopyWithImpl<
  $Res,
  $Val extends UtenteRidottoResponse
>
    implements $UtenteRidottoResponseCopyWith<$Res> {
  _$UtenteRidottoResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of UtenteRidottoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? nome = null,
    Object? cognome = null,
    Object? ruolo = null,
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$UtenteRidottoResponseImplCopyWith<$Res>
    implements $UtenteRidottoResponseCopyWith<$Res> {
  factory _$$UtenteRidottoResponseImplCopyWith(
    _$UtenteRidottoResponseImpl value,
    $Res Function(_$UtenteRidottoResponseImpl) then,
  ) = __$$UtenteRidottoResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String username,
    String nome,
    String cognome,
    String ruolo,
  });
}

/// @nodoc
class __$$UtenteRidottoResponseImplCopyWithImpl<$Res>
    extends
        _$UtenteRidottoResponseCopyWithImpl<$Res, _$UtenteRidottoResponseImpl>
    implements _$$UtenteRidottoResponseImplCopyWith<$Res> {
  __$$UtenteRidottoResponseImplCopyWithImpl(
    _$UtenteRidottoResponseImpl _value,
    $Res Function(_$UtenteRidottoResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of UtenteRidottoResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? username = null,
    Object? nome = null,
    Object? cognome = null,
    Object? ruolo = null,
  }) {
    return _then(
      _$UtenteRidottoResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        username: null == username
            ? _value.username
            : username // ignore: cast_nullable_to_non_nullable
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$UtenteRidottoResponseImpl implements _UtenteRidottoResponse {
  const _$UtenteRidottoResponseImpl({
    required this.id,
    required this.username,
    required this.nome,
    required this.cognome,
    required this.ruolo,
  });

  factory _$UtenteRidottoResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$UtenteRidottoResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String username;
  @override
  final String nome;
  @override
  final String cognome;
  @override
  final String ruolo;

  @override
  String toString() {
    return 'UtenteRidottoResponse(id: $id, username: $username, nome: $nome, cognome: $cognome, ruolo: $ruolo)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$UtenteRidottoResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.username, username) ||
                other.username == username) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.ruolo, ruolo) || other.ruolo == ruolo));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, id, username, nome, cognome, ruolo);

  /// Create a copy of UtenteRidottoResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$UtenteRidottoResponseImplCopyWith<_$UtenteRidottoResponseImpl>
  get copyWith =>
      __$$UtenteRidottoResponseImplCopyWithImpl<_$UtenteRidottoResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$UtenteRidottoResponseImplToJson(this);
  }
}

abstract class _UtenteRidottoResponse implements UtenteRidottoResponse {
  const factory _UtenteRidottoResponse({
    required final int id,
    required final String username,
    required final String nome,
    required final String cognome,
    required final String ruolo,
  }) = _$UtenteRidottoResponseImpl;

  factory _UtenteRidottoResponse.fromJson(Map<String, dynamic> json) =
      _$UtenteRidottoResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get username;
  @override
  String get nome;
  @override
  String get cognome;
  @override
  String get ruolo;

  /// Create a copy of UtenteRidottoResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$UtenteRidottoResponseImplCopyWith<_$UtenteRidottoResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
