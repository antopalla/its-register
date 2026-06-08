// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'azienda_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AziendaResponse _$AziendaResponseFromJson(Map<String, dynamic> json) {
  return _AziendaResponse.fromJson(json);
}

/// @nodoc
mixin _$AziendaResponse {
  int get id => throw _privateConstructorUsedError;
  String get ragioneSociale => throw _privateConstructorUsedError;
  String? get sedeLegale => throw _privateConstructorUsedError;
  String? get referente => throw _privateConstructorUsedError;
  String? get telefono => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get piva => throw _privateConstructorUsedError;

  /// Serializes this AziendaResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AziendaResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AziendaResponseCopyWith<AziendaResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AziendaResponseCopyWith<$Res> {
  factory $AziendaResponseCopyWith(
    AziendaResponse value,
    $Res Function(AziendaResponse) then,
  ) = _$AziendaResponseCopyWithImpl<$Res, AziendaResponse>;
  @useResult
  $Res call({
    int id,
    String ragioneSociale,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    String? piva,
  });
}

/// @nodoc
class _$AziendaResponseCopyWithImpl<$Res, $Val extends AziendaResponse>
    implements $AziendaResponseCopyWith<$Res> {
  _$AziendaResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AziendaResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ragioneSociale = null,
    Object? sedeLegale = freezed,
    Object? referente = freezed,
    Object? telefono = freezed,
    Object? email = freezed,
    Object? piva = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            ragioneSociale: null == ragioneSociale
                ? _value.ragioneSociale
                : ragioneSociale // ignore: cast_nullable_to_non_nullable
                      as String,
            sedeLegale: freezed == sedeLegale
                ? _value.sedeLegale
                : sedeLegale // ignore: cast_nullable_to_non_nullable
                      as String?,
            referente: freezed == referente
                ? _value.referente
                : referente // ignore: cast_nullable_to_non_nullable
                      as String?,
            telefono: freezed == telefono
                ? _value.telefono
                : telefono // ignore: cast_nullable_to_non_nullable
                      as String?,
            email: freezed == email
                ? _value.email
                : email // ignore: cast_nullable_to_non_nullable
                      as String?,
            piva: freezed == piva
                ? _value.piva
                : piva // ignore: cast_nullable_to_non_nullable
                      as String?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AziendaResponseImplCopyWith<$Res>
    implements $AziendaResponseCopyWith<$Res> {
  factory _$$AziendaResponseImplCopyWith(
    _$AziendaResponseImpl value,
    $Res Function(_$AziendaResponseImpl) then,
  ) = __$$AziendaResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String ragioneSociale,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    String? piva,
  });
}

/// @nodoc
class __$$AziendaResponseImplCopyWithImpl<$Res>
    extends _$AziendaResponseCopyWithImpl<$Res, _$AziendaResponseImpl>
    implements _$$AziendaResponseImplCopyWith<$Res> {
  __$$AziendaResponseImplCopyWithImpl(
    _$AziendaResponseImpl _value,
    $Res Function(_$AziendaResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AziendaResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ragioneSociale = null,
    Object? sedeLegale = freezed,
    Object? referente = freezed,
    Object? telefono = freezed,
    Object? email = freezed,
    Object? piva = freezed,
  }) {
    return _then(
      _$AziendaResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        ragioneSociale: null == ragioneSociale
            ? _value.ragioneSociale
            : ragioneSociale // ignore: cast_nullable_to_non_nullable
                  as String,
        sedeLegale: freezed == sedeLegale
            ? _value.sedeLegale
            : sedeLegale // ignore: cast_nullable_to_non_nullable
                  as String?,
        referente: freezed == referente
            ? _value.referente
            : referente // ignore: cast_nullable_to_non_nullable
                  as String?,
        telefono: freezed == telefono
            ? _value.telefono
            : telefono // ignore: cast_nullable_to_non_nullable
                  as String?,
        email: freezed == email
            ? _value.email
            : email // ignore: cast_nullable_to_non_nullable
                  as String?,
        piva: freezed == piva
            ? _value.piva
            : piva // ignore: cast_nullable_to_non_nullable
                  as String?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AziendaResponseImpl implements _AziendaResponse {
  const _$AziendaResponseImpl({
    required this.id,
    required this.ragioneSociale,
    this.sedeLegale,
    this.referente,
    this.telefono,
    this.email,
    this.piva,
  });

  factory _$AziendaResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AziendaResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String ragioneSociale;
  @override
  final String? sedeLegale;
  @override
  final String? referente;
  @override
  final String? telefono;
  @override
  final String? email;
  @override
  final String? piva;

  @override
  String toString() {
    return 'AziendaResponse(id: $id, ragioneSociale: $ragioneSociale, sedeLegale: $sedeLegale, referente: $referente, telefono: $telefono, email: $email, piva: $piva)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AziendaResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ragioneSociale, ragioneSociale) ||
                other.ragioneSociale == ragioneSociale) &&
            (identical(other.sedeLegale, sedeLegale) ||
                other.sedeLegale == sedeLegale) &&
            (identical(other.referente, referente) ||
                other.referente == referente) &&
            (identical(other.telefono, telefono) ||
                other.telefono == telefono) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.piva, piva) || other.piva == piva));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    ragioneSociale,
    sedeLegale,
    referente,
    telefono,
    email,
    piva,
  );

  /// Create a copy of AziendaResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AziendaResponseImplCopyWith<_$AziendaResponseImpl> get copyWith =>
      __$$AziendaResponseImplCopyWithImpl<_$AziendaResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AziendaResponseImplToJson(this);
  }
}

abstract class _AziendaResponse implements AziendaResponse {
  const factory _AziendaResponse({
    required final int id,
    required final String ragioneSociale,
    final String? sedeLegale,
    final String? referente,
    final String? telefono,
    final String? email,
    final String? piva,
  }) = _$AziendaResponseImpl;

  factory _AziendaResponse.fromJson(Map<String, dynamic> json) =
      _$AziendaResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get ragioneSociale;
  @override
  String? get sedeLegale;
  @override
  String? get referente;
  @override
  String? get telefono;
  @override
  String? get email;
  @override
  String? get piva;

  /// Create a copy of AziendaResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AziendaResponseImplCopyWith<_$AziendaResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
