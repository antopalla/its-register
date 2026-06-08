// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'modulo_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ModuloResponse _$ModuloResponseFromJson(Map<String, dynamic> json) {
  return _ModuloResponse.fromJson(json);
}

/// @nodoc
mixin _$ModuloResponse {
  int get id => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  int get oreTotali => throw _privateConstructorUsedError;
  String? get descrizione => throw _privateConstructorUsedError;
  bool get riutilizzabile => throw _privateConstructorUsedError;

  /// Serializes this ModuloResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModuloResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModuloResponseCopyWith<ModuloResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModuloResponseCopyWith<$Res> {
  factory $ModuloResponseCopyWith(
    ModuloResponse value,
    $Res Function(ModuloResponse) then,
  ) = _$ModuloResponseCopyWithImpl<$Res, ModuloResponse>;
  @useResult
  $Res call({
    int id,
    String nome,
    int oreTotali,
    String? descrizione,
    bool riutilizzabile,
  });
}

/// @nodoc
class _$ModuloResponseCopyWithImpl<$Res, $Val extends ModuloResponse>
    implements $ModuloResponseCopyWith<$Res> {
  _$ModuloResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModuloResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nome = null,
    Object? oreTotali = null,
    Object? descrizione = freezed,
    Object? riutilizzabile = null,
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
            oreTotali: null == oreTotali
                ? _value.oreTotali
                : oreTotali // ignore: cast_nullable_to_non_nullable
                      as int,
            descrizione: freezed == descrizione
                ? _value.descrizione
                : descrizione // ignore: cast_nullable_to_non_nullable
                      as String?,
            riutilizzabile: null == riutilizzabile
                ? _value.riutilizzabile
                : riutilizzabile // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModuloResponseImplCopyWith<$Res>
    implements $ModuloResponseCopyWith<$Res> {
  factory _$$ModuloResponseImplCopyWith(
    _$ModuloResponseImpl value,
    $Res Function(_$ModuloResponseImpl) then,
  ) = __$$ModuloResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String nome,
    int oreTotali,
    String? descrizione,
    bool riutilizzabile,
  });
}

/// @nodoc
class __$$ModuloResponseImplCopyWithImpl<$Res>
    extends _$ModuloResponseCopyWithImpl<$Res, _$ModuloResponseImpl>
    implements _$$ModuloResponseImplCopyWith<$Res> {
  __$$ModuloResponseImplCopyWithImpl(
    _$ModuloResponseImpl _value,
    $Res Function(_$ModuloResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModuloResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? nome = null,
    Object? oreTotali = null,
    Object? descrizione = freezed,
    Object? riutilizzabile = null,
  }) {
    return _then(
      _$ModuloResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        oreTotali: null == oreTotali
            ? _value.oreTotali
            : oreTotali // ignore: cast_nullable_to_non_nullable
                  as int,
        descrizione: freezed == descrizione
            ? _value.descrizione
            : descrizione // ignore: cast_nullable_to_non_nullable
                  as String?,
        riutilizzabile: null == riutilizzabile
            ? _value.riutilizzabile
            : riutilizzabile // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModuloResponseImpl implements _ModuloResponse {
  const _$ModuloResponseImpl({
    required this.id,
    required this.nome,
    required this.oreTotali,
    this.descrizione,
    required this.riutilizzabile,
  });

  factory _$ModuloResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModuloResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String nome;
  @override
  final int oreTotali;
  @override
  final String? descrizione;
  @override
  final bool riutilizzabile;

  @override
  String toString() {
    return 'ModuloResponse(id: $id, nome: $nome, oreTotali: $oreTotali, descrizione: $descrizione, riutilizzabile: $riutilizzabile)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModuloResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.oreTotali, oreTotali) ||
                other.oreTotali == oreTotali) &&
            (identical(other.descrizione, descrizione) ||
                other.descrizione == descrizione) &&
            (identical(other.riutilizzabile, riutilizzabile) ||
                other.riutilizzabile == riutilizzabile));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    nome,
    oreTotali,
    descrizione,
    riutilizzabile,
  );

  /// Create a copy of ModuloResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModuloResponseImplCopyWith<_$ModuloResponseImpl> get copyWith =>
      __$$ModuloResponseImplCopyWithImpl<_$ModuloResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ModuloResponseImplToJson(this);
  }
}

abstract class _ModuloResponse implements ModuloResponse {
  const factory _ModuloResponse({
    required final int id,
    required final String nome,
    required final int oreTotali,
    final String? descrizione,
    required final bool riutilizzabile,
  }) = _$ModuloResponseImpl;

  factory _ModuloResponse.fromJson(Map<String, dynamic> json) =
      _$ModuloResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get nome;
  @override
  int get oreTotali;
  @override
  String? get descrizione;
  @override
  bool get riutilizzabile;

  /// Create a copy of ModuloResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModuloResponseImplCopyWith<_$ModuloResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
