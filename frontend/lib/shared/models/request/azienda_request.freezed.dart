// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'azienda_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AziendaRequest _$AziendaRequestFromJson(Map<String, dynamic> json) {
  return _AziendaRequest.fromJson(json);
}

/// @nodoc
mixin _$AziendaRequest {
  String get ragioneSociale => throw _privateConstructorUsedError;
  String? get sedeLegale => throw _privateConstructorUsedError;
  String? get referente => throw _privateConstructorUsedError;
  String? get telefono => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  String? get piva => throw _privateConstructorUsedError;

  /// Serializes this AziendaRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AziendaRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AziendaRequestCopyWith<AziendaRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AziendaRequestCopyWith<$Res> {
  factory $AziendaRequestCopyWith(
    AziendaRequest value,
    $Res Function(AziendaRequest) then,
  ) = _$AziendaRequestCopyWithImpl<$Res, AziendaRequest>;
  @useResult
  $Res call({
    String ragioneSociale,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    String? piva,
  });
}

/// @nodoc
class _$AziendaRequestCopyWithImpl<$Res, $Val extends AziendaRequest>
    implements $AziendaRequestCopyWith<$Res> {
  _$AziendaRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AziendaRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ragioneSociale = null,
    Object? sedeLegale = freezed,
    Object? referente = freezed,
    Object? telefono = freezed,
    Object? email = freezed,
    Object? piva = freezed,
  }) {
    return _then(
      _value.copyWith(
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
abstract class _$$AziendaRequestImplCopyWith<$Res>
    implements $AziendaRequestCopyWith<$Res> {
  factory _$$AziendaRequestImplCopyWith(
    _$AziendaRequestImpl value,
    $Res Function(_$AziendaRequestImpl) then,
  ) = __$$AziendaRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String ragioneSociale,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    String? piva,
  });
}

/// @nodoc
class __$$AziendaRequestImplCopyWithImpl<$Res>
    extends _$AziendaRequestCopyWithImpl<$Res, _$AziendaRequestImpl>
    implements _$$AziendaRequestImplCopyWith<$Res> {
  __$$AziendaRequestImplCopyWithImpl(
    _$AziendaRequestImpl _value,
    $Res Function(_$AziendaRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AziendaRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? ragioneSociale = null,
    Object? sedeLegale = freezed,
    Object? referente = freezed,
    Object? telefono = freezed,
    Object? email = freezed,
    Object? piva = freezed,
  }) {
    return _then(
      _$AziendaRequestImpl(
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
class _$AziendaRequestImpl implements _AziendaRequest {
  const _$AziendaRequestImpl({
    required this.ragioneSociale,
    this.sedeLegale,
    this.referente,
    this.telefono,
    this.email,
    this.piva,
  });

  factory _$AziendaRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$AziendaRequestImplFromJson(json);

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
    return 'AziendaRequest(ragioneSociale: $ragioneSociale, sedeLegale: $sedeLegale, referente: $referente, telefono: $telefono, email: $email, piva: $piva)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AziendaRequestImpl &&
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
    ragioneSociale,
    sedeLegale,
    referente,
    telefono,
    email,
    piva,
  );

  /// Create a copy of AziendaRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AziendaRequestImplCopyWith<_$AziendaRequestImpl> get copyWith =>
      __$$AziendaRequestImplCopyWithImpl<_$AziendaRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AziendaRequestImplToJson(this);
  }
}

abstract class _AziendaRequest implements AziendaRequest {
  const factory _AziendaRequest({
    required final String ragioneSociale,
    final String? sedeLegale,
    final String? referente,
    final String? telefono,
    final String? email,
    final String? piva,
  }) = _$AziendaRequestImpl;

  factory _AziendaRequest.fromJson(Map<String, dynamic> json) =
      _$AziendaRequestImpl.fromJson;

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

  /// Create a copy of AziendaRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AziendaRequestImplCopyWith<_$AziendaRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
