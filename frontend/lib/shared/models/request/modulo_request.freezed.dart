// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'modulo_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ModuloRequest _$ModuloRequestFromJson(Map<String, dynamic> json) {
  return _ModuloRequest.fromJson(json);
}

/// @nodoc
mixin _$ModuloRequest {
  String get nome => throw _privateConstructorUsedError;
  int get oreTotali => throw _privateConstructorUsedError;
  String? get descrizione => throw _privateConstructorUsedError;

  /// Serializes this ModuloRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ModuloRequestCopyWith<ModuloRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ModuloRequestCopyWith<$Res> {
  factory $ModuloRequestCopyWith(
    ModuloRequest value,
    $Res Function(ModuloRequest) then,
  ) = _$ModuloRequestCopyWithImpl<$Res, ModuloRequest>;
  @useResult
  $Res call({String nome, int oreTotali, String? descrizione});
}

/// @nodoc
class _$ModuloRequestCopyWithImpl<$Res, $Val extends ModuloRequest>
    implements $ModuloRequestCopyWith<$Res> {
  _$ModuloRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? oreTotali = null,
    Object? descrizione = freezed,
  }) {
    return _then(
      _value.copyWith(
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
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ModuloRequestImplCopyWith<$Res>
    implements $ModuloRequestCopyWith<$Res> {
  factory _$$ModuloRequestImplCopyWith(
    _$ModuloRequestImpl value,
    $Res Function(_$ModuloRequestImpl) then,
  ) = __$$ModuloRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({String nome, int oreTotali, String? descrizione});
}

/// @nodoc
class __$$ModuloRequestImplCopyWithImpl<$Res>
    extends _$ModuloRequestCopyWithImpl<$Res, _$ModuloRequestImpl>
    implements _$$ModuloRequestImplCopyWith<$Res> {
  __$$ModuloRequestImplCopyWithImpl(
    _$ModuloRequestImpl _value,
    $Res Function(_$ModuloRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? nome = null,
    Object? oreTotali = null,
    Object? descrizione = freezed,
  }) {
    return _then(
      _$ModuloRequestImpl(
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
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ModuloRequestImpl implements _ModuloRequest {
  const _$ModuloRequestImpl({
    required this.nome,
    required this.oreTotali,
    this.descrizione,
  });

  factory _$ModuloRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$ModuloRequestImplFromJson(json);

  @override
  final String nome;
  @override
  final int oreTotali;
  @override
  final String? descrizione;

  @override
  String toString() {
    return 'ModuloRequest(nome: $nome, oreTotali: $oreTotali, descrizione: $descrizione)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ModuloRequestImpl &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.oreTotali, oreTotali) ||
                other.oreTotali == oreTotali) &&
            (identical(other.descrizione, descrizione) ||
                other.descrizione == descrizione));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, nome, oreTotali, descrizione);

  /// Create a copy of ModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ModuloRequestImplCopyWith<_$ModuloRequestImpl> get copyWith =>
      __$$ModuloRequestImplCopyWithImpl<_$ModuloRequestImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$ModuloRequestImplToJson(this);
  }
}

abstract class _ModuloRequest implements ModuloRequest {
  const factory _ModuloRequest({
    required final String nome,
    required final int oreTotali,
    final String? descrizione,
  }) = _$ModuloRequestImpl;

  factory _ModuloRequest.fromJson(Map<String, dynamic> json) =
      _$ModuloRequestImpl.fromJson;

  @override
  String get nome;
  @override
  int get oreTotali;
  @override
  String? get descrizione;

  /// Create a copy of ModuloRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ModuloRequestImplCopyWith<_$ModuloRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
