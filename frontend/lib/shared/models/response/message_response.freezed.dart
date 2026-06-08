// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'message_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

MessageResponse _$MessageResponseFromJson(Map<String, dynamic> json) {
  return _MessageResponse.fromJson(json);
}

/// @nodoc
mixin _$MessageResponse {
  int get id => throw _privateConstructorUsedError;
  int get conversazioneId => throw _privateConstructorUsedError;
  int get mittenteId => throw _privateConstructorUsedError;
  String get mittenteUsername => throw _privateConstructorUsedError;
  String get testo => throw _privateConstructorUsedError;
  String get timestamp => throw _privateConstructorUsedError;
  bool get letto => throw _privateConstructorUsedError;

  /// Serializes this MessageResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of MessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $MessageResponseCopyWith<MessageResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $MessageResponseCopyWith<$Res> {
  factory $MessageResponseCopyWith(
    MessageResponse value,
    $Res Function(MessageResponse) then,
  ) = _$MessageResponseCopyWithImpl<$Res, MessageResponse>;
  @useResult
  $Res call({
    int id,
    int conversazioneId,
    int mittenteId,
    String mittenteUsername,
    String testo,
    String timestamp,
    bool letto,
  });
}

/// @nodoc
class _$MessageResponseCopyWithImpl<$Res, $Val extends MessageResponse>
    implements $MessageResponseCopyWith<$Res> {
  _$MessageResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of MessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? conversazioneId = null,
    Object? mittenteId = null,
    Object? mittenteUsername = null,
    Object? testo = null,
    Object? timestamp = null,
    Object? letto = null,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            conversazioneId: null == conversazioneId
                ? _value.conversazioneId
                : conversazioneId // ignore: cast_nullable_to_non_nullable
                      as int,
            mittenteId: null == mittenteId
                ? _value.mittenteId
                : mittenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            mittenteUsername: null == mittenteUsername
                ? _value.mittenteUsername
                : mittenteUsername // ignore: cast_nullable_to_non_nullable
                      as String,
            testo: null == testo
                ? _value.testo
                : testo // ignore: cast_nullable_to_non_nullable
                      as String,
            timestamp: null == timestamp
                ? _value.timestamp
                : timestamp // ignore: cast_nullable_to_non_nullable
                      as String,
            letto: null == letto
                ? _value.letto
                : letto // ignore: cast_nullable_to_non_nullable
                      as bool,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$MessageResponseImplCopyWith<$Res>
    implements $MessageResponseCopyWith<$Res> {
  factory _$$MessageResponseImplCopyWith(
    _$MessageResponseImpl value,
    $Res Function(_$MessageResponseImpl) then,
  ) = __$$MessageResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    int conversazioneId,
    int mittenteId,
    String mittenteUsername,
    String testo,
    String timestamp,
    bool letto,
  });
}

/// @nodoc
class __$$MessageResponseImplCopyWithImpl<$Res>
    extends _$MessageResponseCopyWithImpl<$Res, _$MessageResponseImpl>
    implements _$$MessageResponseImplCopyWith<$Res> {
  __$$MessageResponseImplCopyWithImpl(
    _$MessageResponseImpl _value,
    $Res Function(_$MessageResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of MessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? conversazioneId = null,
    Object? mittenteId = null,
    Object? mittenteUsername = null,
    Object? testo = null,
    Object? timestamp = null,
    Object? letto = null,
  }) {
    return _then(
      _$MessageResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        conversazioneId: null == conversazioneId
            ? _value.conversazioneId
            : conversazioneId // ignore: cast_nullable_to_non_nullable
                  as int,
        mittenteId: null == mittenteId
            ? _value.mittenteId
            : mittenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        mittenteUsername: null == mittenteUsername
            ? _value.mittenteUsername
            : mittenteUsername // ignore: cast_nullable_to_non_nullable
                  as String,
        testo: null == testo
            ? _value.testo
            : testo // ignore: cast_nullable_to_non_nullable
                  as String,
        timestamp: null == timestamp
            ? _value.timestamp
            : timestamp // ignore: cast_nullable_to_non_nullable
                  as String,
        letto: null == letto
            ? _value.letto
            : letto // ignore: cast_nullable_to_non_nullable
                  as bool,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$MessageResponseImpl implements _MessageResponse {
  const _$MessageResponseImpl({
    required this.id,
    required this.conversazioneId,
    required this.mittenteId,
    required this.mittenteUsername,
    required this.testo,
    required this.timestamp,
    required this.letto,
  });

  factory _$MessageResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$MessageResponseImplFromJson(json);

  @override
  final int id;
  @override
  final int conversazioneId;
  @override
  final int mittenteId;
  @override
  final String mittenteUsername;
  @override
  final String testo;
  @override
  final String timestamp;
  @override
  final bool letto;

  @override
  String toString() {
    return 'MessageResponse(id: $id, conversazioneId: $conversazioneId, mittenteId: $mittenteId, mittenteUsername: $mittenteUsername, testo: $testo, timestamp: $timestamp, letto: $letto)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$MessageResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.conversazioneId, conversazioneId) ||
                other.conversazioneId == conversazioneId) &&
            (identical(other.mittenteId, mittenteId) ||
                other.mittenteId == mittenteId) &&
            (identical(other.mittenteUsername, mittenteUsername) ||
                other.mittenteUsername == mittenteUsername) &&
            (identical(other.testo, testo) || other.testo == testo) &&
            (identical(other.timestamp, timestamp) ||
                other.timestamp == timestamp) &&
            (identical(other.letto, letto) || other.letto == letto));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    conversazioneId,
    mittenteId,
    mittenteUsername,
    testo,
    timestamp,
    letto,
  );

  /// Create a copy of MessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$MessageResponseImplCopyWith<_$MessageResponseImpl> get copyWith =>
      __$$MessageResponseImplCopyWithImpl<_$MessageResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$MessageResponseImplToJson(this);
  }
}

abstract class _MessageResponse implements MessageResponse {
  const factory _MessageResponse({
    required final int id,
    required final int conversazioneId,
    required final int mittenteId,
    required final String mittenteUsername,
    required final String testo,
    required final String timestamp,
    required final bool letto,
  }) = _$MessageResponseImpl;

  factory _MessageResponse.fromJson(Map<String, dynamic> json) =
      _$MessageResponseImpl.fromJson;

  @override
  int get id;
  @override
  int get conversazioneId;
  @override
  int get mittenteId;
  @override
  String get mittenteUsername;
  @override
  String get testo;
  @override
  String get timestamp;
  @override
  bool get letto;

  /// Create a copy of MessageResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$MessageResponseImplCopyWith<_$MessageResponseImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
