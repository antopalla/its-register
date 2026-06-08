// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'import_warning_detail.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

ImportWarningDetail _$ImportWarningDetailFromJson(Map<String, dynamic> json) {
  return _ImportWarningDetail.fromJson(json);
}

/// @nodoc
mixin _$ImportWarningDetail {
  int get riga => throw _privateConstructorUsedError;
  String get ruoloRilevato => throw _privateConstructorUsedError;
  String get messaggio => throw _privateConstructorUsedError;

  /// Serializes this ImportWarningDetail to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of ImportWarningDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $ImportWarningDetailCopyWith<ImportWarningDetail> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ImportWarningDetailCopyWith<$Res> {
  factory $ImportWarningDetailCopyWith(
    ImportWarningDetail value,
    $Res Function(ImportWarningDetail) then,
  ) = _$ImportWarningDetailCopyWithImpl<$Res, ImportWarningDetail>;
  @useResult
  $Res call({int riga, String ruoloRilevato, String messaggio});
}

/// @nodoc
class _$ImportWarningDetailCopyWithImpl<$Res, $Val extends ImportWarningDetail>
    implements $ImportWarningDetailCopyWith<$Res> {
  _$ImportWarningDetailCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of ImportWarningDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? riga = null,
    Object? ruoloRilevato = null,
    Object? messaggio = null,
  }) {
    return _then(
      _value.copyWith(
            riga: null == riga
                ? _value.riga
                : riga // ignore: cast_nullable_to_non_nullable
                      as int,
            ruoloRilevato: null == ruoloRilevato
                ? _value.ruoloRilevato
                : ruoloRilevato // ignore: cast_nullable_to_non_nullable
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
abstract class _$$ImportWarningDetailImplCopyWith<$Res>
    implements $ImportWarningDetailCopyWith<$Res> {
  factory _$$ImportWarningDetailImplCopyWith(
    _$ImportWarningDetailImpl value,
    $Res Function(_$ImportWarningDetailImpl) then,
  ) = __$$ImportWarningDetailImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int riga, String ruoloRilevato, String messaggio});
}

/// @nodoc
class __$$ImportWarningDetailImplCopyWithImpl<$Res>
    extends _$ImportWarningDetailCopyWithImpl<$Res, _$ImportWarningDetailImpl>
    implements _$$ImportWarningDetailImplCopyWith<$Res> {
  __$$ImportWarningDetailImplCopyWithImpl(
    _$ImportWarningDetailImpl _value,
    $Res Function(_$ImportWarningDetailImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of ImportWarningDetail
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? riga = null,
    Object? ruoloRilevato = null,
    Object? messaggio = null,
  }) {
    return _then(
      _$ImportWarningDetailImpl(
        riga: null == riga
            ? _value.riga
            : riga // ignore: cast_nullable_to_non_nullable
                  as int,
        ruoloRilevato: null == ruoloRilevato
            ? _value.ruoloRilevato
            : ruoloRilevato // ignore: cast_nullable_to_non_nullable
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
class _$ImportWarningDetailImpl implements _ImportWarningDetail {
  const _$ImportWarningDetailImpl({
    required this.riga,
    required this.ruoloRilevato,
    required this.messaggio,
  });

  factory _$ImportWarningDetailImpl.fromJson(Map<String, dynamic> json) =>
      _$$ImportWarningDetailImplFromJson(json);

  @override
  final int riga;
  @override
  final String ruoloRilevato;
  @override
  final String messaggio;

  @override
  String toString() {
    return 'ImportWarningDetail(riga: $riga, ruoloRilevato: $ruoloRilevato, messaggio: $messaggio)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ImportWarningDetailImpl &&
            (identical(other.riga, riga) || other.riga == riga) &&
            (identical(other.ruoloRilevato, ruoloRilevato) ||
                other.ruoloRilevato == ruoloRilevato) &&
            (identical(other.messaggio, messaggio) ||
                other.messaggio == messaggio));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, riga, ruoloRilevato, messaggio);

  /// Create a copy of ImportWarningDetail
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$ImportWarningDetailImplCopyWith<_$ImportWarningDetailImpl> get copyWith =>
      __$$ImportWarningDetailImplCopyWithImpl<_$ImportWarningDetailImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$ImportWarningDetailImplToJson(this);
  }
}

abstract class _ImportWarningDetail implements ImportWarningDetail {
  const factory _ImportWarningDetail({
    required final int riga,
    required final String ruoloRilevato,
    required final String messaggio,
  }) = _$ImportWarningDetailImpl;

  factory _ImportWarningDetail.fromJson(Map<String, dynamic> json) =
      _$ImportWarningDetailImpl.fromJson;

  @override
  int get riga;
  @override
  String get ruoloRilevato;
  @override
  String get messaggio;

  /// Create a copy of ImportWarningDetail
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$ImportWarningDetailImplCopyWith<_$ImportWarningDetailImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
