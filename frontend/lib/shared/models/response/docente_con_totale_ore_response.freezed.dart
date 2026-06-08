// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'docente_con_totale_ore_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

DocenteConTotaleOreResponse _$DocenteConTotaleOreResponseFromJson(
  Map<String, dynamic> json,
) {
  return _DocenteConTotaleOreResponse.fromJson(json);
}

/// @nodoc
mixin _$DocenteConTotaleOreResponse {
  int get docenteId => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  String get cognome => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  int get totaleOre => throw _privateConstructorUsedError;

  /// Serializes this DocenteConTotaleOreResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of DocenteConTotaleOreResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $DocenteConTotaleOreResponseCopyWith<DocenteConTotaleOreResponse>
  get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $DocenteConTotaleOreResponseCopyWith<$Res> {
  factory $DocenteConTotaleOreResponseCopyWith(
    DocenteConTotaleOreResponse value,
    $Res Function(DocenteConTotaleOreResponse) then,
  ) =
      _$DocenteConTotaleOreResponseCopyWithImpl<
        $Res,
        DocenteConTotaleOreResponse
      >;
  @useResult
  $Res call({
    int docenteId,
    String nome,
    String cognome,
    String email,
    int totaleOre,
  });
}

/// @nodoc
class _$DocenteConTotaleOreResponseCopyWithImpl<
  $Res,
  $Val extends DocenteConTotaleOreResponse
>
    implements $DocenteConTotaleOreResponseCopyWith<$Res> {
  _$DocenteConTotaleOreResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of DocenteConTotaleOreResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docenteId = null,
    Object? nome = null,
    Object? cognome = null,
    Object? email = null,
    Object? totaleOre = null,
  }) {
    return _then(
      _value.copyWith(
            docenteId: null == docenteId
                ? _value.docenteId
                : docenteId // ignore: cast_nullable_to_non_nullable
                      as int,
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
            totaleOre: null == totaleOre
                ? _value.totaleOre
                : totaleOre // ignore: cast_nullable_to_non_nullable
                      as int,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$DocenteConTotaleOreResponseImplCopyWith<$Res>
    implements $DocenteConTotaleOreResponseCopyWith<$Res> {
  factory _$$DocenteConTotaleOreResponseImplCopyWith(
    _$DocenteConTotaleOreResponseImpl value,
    $Res Function(_$DocenteConTotaleOreResponseImpl) then,
  ) = __$$DocenteConTotaleOreResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int docenteId,
    String nome,
    String cognome,
    String email,
    int totaleOre,
  });
}

/// @nodoc
class __$$DocenteConTotaleOreResponseImplCopyWithImpl<$Res>
    extends
        _$DocenteConTotaleOreResponseCopyWithImpl<
          $Res,
          _$DocenteConTotaleOreResponseImpl
        >
    implements _$$DocenteConTotaleOreResponseImplCopyWith<$Res> {
  __$$DocenteConTotaleOreResponseImplCopyWithImpl(
    _$DocenteConTotaleOreResponseImpl _value,
    $Res Function(_$DocenteConTotaleOreResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of DocenteConTotaleOreResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? docenteId = null,
    Object? nome = null,
    Object? cognome = null,
    Object? email = null,
    Object? totaleOre = null,
  }) {
    return _then(
      _$DocenteConTotaleOreResponseImpl(
        docenteId: null == docenteId
            ? _value.docenteId
            : docenteId // ignore: cast_nullable_to_non_nullable
                  as int,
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
        totaleOre: null == totaleOre
            ? _value.totaleOre
            : totaleOre // ignore: cast_nullable_to_non_nullable
                  as int,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$DocenteConTotaleOreResponseImpl
    implements _DocenteConTotaleOreResponse {
  const _$DocenteConTotaleOreResponseImpl({
    required this.docenteId,
    required this.nome,
    required this.cognome,
    required this.email,
    required this.totaleOre,
  });

  factory _$DocenteConTotaleOreResponseImpl.fromJson(
    Map<String, dynamic> json,
  ) => _$$DocenteConTotaleOreResponseImplFromJson(json);

  @override
  final int docenteId;
  @override
  final String nome;
  @override
  final String cognome;
  @override
  final String email;
  @override
  final int totaleOre;

  @override
  String toString() {
    return 'DocenteConTotaleOreResponse(docenteId: $docenteId, nome: $nome, cognome: $cognome, email: $email, totaleOre: $totaleOre)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$DocenteConTotaleOreResponseImpl &&
            (identical(other.docenteId, docenteId) ||
                other.docenteId == docenteId) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.totaleOre, totaleOre) ||
                other.totaleOre == totaleOre));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode =>
      Object.hash(runtimeType, docenteId, nome, cognome, email, totaleOre);

  /// Create a copy of DocenteConTotaleOreResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$DocenteConTotaleOreResponseImplCopyWith<_$DocenteConTotaleOreResponseImpl>
  get copyWith =>
      __$$DocenteConTotaleOreResponseImplCopyWithImpl<
        _$DocenteConTotaleOreResponseImpl
      >(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$DocenteConTotaleOreResponseImplToJson(this);
  }
}

abstract class _DocenteConTotaleOreResponse
    implements DocenteConTotaleOreResponse {
  const factory _DocenteConTotaleOreResponse({
    required final int docenteId,
    required final String nome,
    required final String cognome,
    required final String email,
    required final int totaleOre,
  }) = _$DocenteConTotaleOreResponseImpl;

  factory _DocenteConTotaleOreResponse.fromJson(Map<String, dynamic> json) =
      _$DocenteConTotaleOreResponseImpl.fromJson;

  @override
  int get docenteId;
  @override
  String get nome;
  @override
  String get cognome;
  @override
  String get email;
  @override
  int get totaleOre;

  /// Create a copy of DocenteConTotaleOreResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$DocenteConTotaleOreResponseImplCopyWith<_$DocenteConTotaleOreResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}
