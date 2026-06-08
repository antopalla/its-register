// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_error_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ImportErrorDetail _$ImportErrorDetailFromJson(Map<String, dynamic> json) {
  return _ImportErrorDetail.fromJson(json);
}

/// @nodoc
mixin _$ImportErrorDetail {
  int get riga => throw _privateConstructorUsedError;
  String get campo => throw _privateConstructorUsedError;
  String get messaggio => throw _privateConstructorUsedError;

  /// Serializes this ImportErrorDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportErrorDetailCopyWith<ImportErrorDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportErrorDetailCopyWith<$Res> {
  factory $ImportErrorDetailCopyWith(
    ImportErrorDetail value,
    $Res Function(ImportErrorDetail) then,
  ) = _$ImportErrorDetailCopyWithImpl<$Res, ImportErrorDetail>;
  @useResult
  $Res call({int riga, String campo, String messaggio});
}

/// @nodoc
class _$ImportErrorDetailCopyWithImpl<$Res, $Val extends ImportErrorDetail>
    implements $ImportErrorDetailCopyWith<$Res> {
  _$ImportErrorDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? riga = null,
    Object? campo = null,
    Object? messaggio = null,
  }) {
    return _then(
      _value.copyWith(
            riga: null == riga
                ? _value.riga
                : riga // ignore: cast_nullable_to_non_nullable
                      as int,
            campo: null == campo
                ? _value.campo
                : campo // ignore: cast_nullable_to_non_nullable
                      as String,
            messaggio: null == messaggio
                ? _value.messaggio
                : messaggio // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$ImportErrorDetailImplCopyWith<$Res>
    implements $ImportErrorDetailCopyWith<$Res> {
  factory _$$ImportErrorDetailImplCopyWith(
    _$ImportErrorDetailImpl value,
    $Res Function(_$ImportErrorDetailImpl) then,
  ) = __$$ImportErrorDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int riga, String campo, String messaggio});
}

/// @nodoc
class __$$ImportErrorDetailImplCopyWithImpl<$Res>
    extends _$ImportErrorDetailCopyWithImpl<$Res, _$ImportErrorDetailImpl>
    implements _$$ImportErrorDetailImplCopyWith<$Res> {
  __$$ImportErrorDetailImplCopyWithImpl(
    _$ImportErrorDetailImpl _value,
    $Res Function(_$ImportErrorDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? riga = null,
    Object? campo = null,
    Object? messaggio = null,
  }) {
    return _then(
      _$ImportErrorDetailImpl(
        riga: null == riga
            ? _value.riga
            : riga // ignore: cast_nullable_to_non_nullable
                  as int,
        campo: null == campo
            ? _value.campo
            : campo // ignore: cast_nullable_to_non_nullable
                  as String,
        messaggio: null == messaggio
            ? _value.messaggio
            : messaggio // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$ImportErrorDetailImpl implements _ImportErrorDetail {
  const _$ImportErrorDetailImpl({
    required this.riga,
    required this.campo,
    required this.messaggio,
  });

  factory _$ImportErrorDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportErrorDetailImplFromJson(json);

  @override
  final int riga;
  @override
  final String campo;
  @override
  final String messaggio;

  @override
  String toString() {
    return 'ImportErrorDetail(riga: $riga, campo: $campo, messaggio: $messaggio)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportErrorDetailImpl &&
            (identical(other.riga, riga) || other.riga == riga) &&
            (identical(other.campo, campo) || other.campo == campo) &&
            (identical(other.messaggio, messaggio) ||
                other.messaggio == messaggio));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, riga, campo, messaggio);

  /// Create a copy of ImportErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportErrorDetailImplCopyWith<_$ImportErrorDetailImpl> get copyWith =>
      __$$ImportErrorDetailImplCopyWithImpl<_$ImportErrorDetailImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportErrorDetailImplToJson(this);
  }
}

abstract class _ImportErrorDetail implements ImportErrorDetail {
  const factory _ImportErrorDetail({
    required final int riga,
    required final String campo,
    required final String messaggio,
  }) = _$ImportErrorDetailImpl;

  factory _ImportErrorDetail.fromJson(Map<String, dynamic> json) =
      _$ImportErrorDetailImpl.fromJson;

  @override
  int get riga;
  @override
  String get campo;
  @override
  String get messaggio;

  /// Create a copy of ImportErrorDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportErrorDetailImplCopyWith<_$ImportErrorDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
