// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'circolare_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

CircolareRequest _$CircolareRequestFromJson(Map<String, dynamic> json) {
  return _CircolareRequest.fromJson(json);
}

/// @nodoc
mixin _$CircolareRequest {
  String get titolo => throw _privateConstructorUsedError;
  String get corpo => throw _privateConstructorUsedError;
  Priorita get priorita => throw _privateConstructorUsedError;
  List<CircolareDestinatarioRequest> get destinatari =>
      throw _privateConstructorUsedError;

  /// Serializes this CircolareRequest to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of CircolareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $CircolareRequestCopyWith<CircolareRequest> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $CircolareRequestCopyWith<$Res> {
  factory $CircolareRequestCopyWith(
    CircolareRequest value,
    $Res Function(CircolareRequest) then,
  ) = _$CircolareRequestCopyWithImpl<$Res, CircolareRequest>;
  @useResult
  $Res call({
    String titolo,
    String corpo,
    Priorita priorita,
    List<CircolareDestinatarioRequest> destinatari,
  });
}

/// @nodoc
class _$CircolareRequestCopyWithImpl<$Res, $Val extends CircolareRequest>
    implements $CircolareRequestCopyWith<$Res> {
  _$CircolareRequestCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of CircolareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? titolo = null,
    Object? corpo = null,
    Object? priorita = null,
    Object? destinatari = null,
  }) {
    return _then(
      _value.copyWith(
            titolo: null == titolo
                ? _value.titolo
                : titolo // ignore: cast_nullable_to_non_nullable
                      as String,
            corpo: null == corpo
                ? _value.corpo
                : corpo // ignore: cast_nullable_to_non_nullable
                      as String,
            priorita: null == priorita
                ? _value.priorita
                : priorita // ignore: cast_nullable_to_non_nullable
                      as Priorita,
            destinatari: null == destinatari
                ? _value.destinatari
                : destinatari // ignore: cast_nullable_to_non_nullable
                      as List<CircolareDestinatarioRequest>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$CircolareRequestImplCopyWith<$Res>
    implements $CircolareRequestCopyWith<$Res> {
  factory _$$CircolareRequestImplCopyWith(
    _$CircolareRequestImpl value,
    $Res Function(_$CircolareRequestImpl) then,
  ) = __$$CircolareRequestImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    String titolo,
    String corpo,
    Priorita priorita,
    List<CircolareDestinatarioRequest> destinatari,
  });
}

/// @nodoc
class __$$CircolareRequestImplCopyWithImpl<$Res>
    extends _$CircolareRequestCopyWithImpl<$Res, _$CircolareRequestImpl>
    implements _$$CircolareRequestImplCopyWith<$Res> {
  __$$CircolareRequestImplCopyWithImpl(
    _$CircolareRequestImpl _value,
    $Res Function(_$CircolareRequestImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of CircolareRequest
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? titolo = null,
    Object? corpo = null,
    Object? priorita = null,
    Object? destinatari = null,
  }) {
    return _then(
      _$CircolareRequestImpl(
        titolo: null == titolo
            ? _value.titolo
            : titolo // ignore: cast_nullable_to_non_nullable
                  as String,
        corpo: null == corpo
            ? _value.corpo
            : corpo // ignore: cast_nullable_to_non_nullable
                  as String,
        priorita: null == priorita
            ? _value.priorita
            : priorita // ignore: cast_nullable_to_non_nullable
                  as Priorita,
        destinatari: null == destinatari
            ? _value._destinatari
            : destinatari // ignore: cast_nullable_to_non_nullable
                  as List<CircolareDestinatarioRequest>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$CircolareRequestImpl implements _CircolareRequest {
  const _$CircolareRequestImpl({
    required this.titolo,
    required this.corpo,
    required this.priorita,
    required final List<CircolareDestinatarioRequest> destinatari,
  }) : _destinatari = destinatari;

  factory _$CircolareRequestImpl.fromJson(Map<String, dynamic> json) =>
      _$$CircolareRequestImplFromJson(json);

  @override
  final String titolo;
  @override
  final String corpo;
  @override
  final Priorita priorita;
  final List<CircolareDestinatarioRequest> _destinatari;
  @override
  List<CircolareDestinatarioRequest> get destinatari {
    if (_destinatari is EqualUnmodifiableListView) return _destinatari;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_destinatari);
  }

  @override
  String toString() {
    return 'CircolareRequest(titolo: $titolo, corpo: $corpo, priorita: $priorita, destinatari: $destinatari)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$CircolareRequestImpl &&
            (identical(other.titolo, titolo) || other.titolo == titolo) &&
            (identical(other.corpo, corpo) || other.corpo == corpo) &&
            (identical(other.priorita, priorita) ||
                other.priorita == priorita) &&
            const DeepCollectionEquality().equals(
              other._destinatari,
              _destinatari,
            ));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    titolo,
    corpo,
    priorita,
    const DeepCollectionEquality().hash(_destinatari),
  );

  /// Create a copy of CircolareRequest
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$CircolareRequestImplCopyWith<_$CircolareRequestImpl> get copyWith =>
      __$$CircolareRequestImplCopyWithImpl<_$CircolareRequestImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$CircolareRequestImplToJson(this);
  }
}

abstract class _CircolareRequest implements CircolareRequest {
  const factory _CircolareRequest({
    required final String titolo,
    required final String corpo,
    required final Priorita priorita,
    required final List<CircolareDestinatarioRequest> destinatari,
  }) = _$CircolareRequestImpl;

  factory _CircolareRequest.fromJson(Map<String, dynamic> json) =
      _$CircolareRequestImpl.fromJson;

  @override
  String get titolo;
  @override
  String get corpo;
  @override
  Priorita get priorita;
  @override
  List<CircolareDestinatarioRequest> get destinatari;

  /// Create a copy of CircolareRequest
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$CircolareRequestImplCopyWith<_$CircolareRequestImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
