// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'azienda_detail_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
  'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models',
);

AziendaDetailResponse _$AziendaDetailResponseFromJson(
  Map<String, dynamic> json,
) {
  return _AziendaDetailResponse.fromJson(json);
}

/// @nodoc
mixin _$AziendaDetailResponse {
  int get id => throw _privateConstructorUsedError;
  String get ragioneSociale => throw _privateConstructorUsedError;
  String? get pIva => throw _privateConstructorUsedError;
  String? get sedeLegale => throw _privateConstructorUsedError;
  String? get referente => throw _privateConstructorUsedError;
  String? get telefono => throw _privateConstructorUsedError;
  String? get email => throw _privateConstructorUsedError;
  List<TutorAziendaleInfo> get tutorAziendali =>
      throw _privateConstructorUsedError;
  List<StageInfo> get stage => throw _privateConstructorUsedError;

  /// Serializes this AziendaDetailResponse to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of AziendaDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $AziendaDetailResponseCopyWith<AziendaDetailResponse> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $AziendaDetailResponseCopyWith<$Res> {
  factory $AziendaDetailResponseCopyWith(
    AziendaDetailResponse value,
    $Res Function(AziendaDetailResponse) then,
  ) = _$AziendaDetailResponseCopyWithImpl<$Res, AziendaDetailResponse>;
  @useResult
  $Res call({
    int id,
    String ragioneSociale,
    String? pIva,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    List<TutorAziendaleInfo> tutorAziendali,
    List<StageInfo> stage,
  });
}

/// @nodoc
class _$AziendaDetailResponseCopyWithImpl<
  $Res,
  $Val extends AziendaDetailResponse
>
    implements $AziendaDetailResponseCopyWith<$Res> {
  _$AziendaDetailResponseCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of AziendaDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ragioneSociale = null,
    Object? pIva = freezed,
    Object? sedeLegale = freezed,
    Object? referente = freezed,
    Object? telefono = freezed,
    Object? email = freezed,
    Object? tutorAziendali = null,
    Object? stage = null,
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
            pIva: freezed == pIva
                ? _value.pIva
                : pIva // ignore: cast_nullable_to_non_nullable
                      as String?,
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
            tutorAziendali: null == tutorAziendali
                ? _value.tutorAziendali
                : tutorAziendali // ignore: cast_nullable_to_non_nullable
                      as List<TutorAziendaleInfo>,
            stage: null == stage
                ? _value.stage
                : stage // ignore: cast_nullable_to_non_nullable
                      as List<StageInfo>,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$AziendaDetailResponseImplCopyWith<$Res>
    implements $AziendaDetailResponseCopyWith<$Res> {
  factory _$$AziendaDetailResponseImplCopyWith(
    _$AziendaDetailResponseImpl value,
    $Res Function(_$AziendaDetailResponseImpl) then,
  ) = __$$AziendaDetailResponseImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String ragioneSociale,
    String? pIva,
    String? sedeLegale,
    String? referente,
    String? telefono,
    String? email,
    List<TutorAziendaleInfo> tutorAziendali,
    List<StageInfo> stage,
  });
}

/// @nodoc
class __$$AziendaDetailResponseImplCopyWithImpl<$Res>
    extends
        _$AziendaDetailResponseCopyWithImpl<$Res, _$AziendaDetailResponseImpl>
    implements _$$AziendaDetailResponseImplCopyWith<$Res> {
  __$$AziendaDetailResponseImplCopyWithImpl(
    _$AziendaDetailResponseImpl _value,
    $Res Function(_$AziendaDetailResponseImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of AziendaDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? ragioneSociale = null,
    Object? pIva = freezed,
    Object? sedeLegale = freezed,
    Object? referente = freezed,
    Object? telefono = freezed,
    Object? email = freezed,
    Object? tutorAziendali = null,
    Object? stage = null,
  }) {
    return _then(
      _$AziendaDetailResponseImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        ragioneSociale: null == ragioneSociale
            ? _value.ragioneSociale
            : ragioneSociale // ignore: cast_nullable_to_non_nullable
                  as String,
        pIva: freezed == pIva
            ? _value.pIva
            : pIva // ignore: cast_nullable_to_non_nullable
                  as String?,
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
        tutorAziendali: null == tutorAziendali
            ? _value._tutorAziendali
            : tutorAziendali // ignore: cast_nullable_to_non_nullable
                  as List<TutorAziendaleInfo>,
        stage: null == stage
            ? _value._stage
            : stage // ignore: cast_nullable_to_non_nullable
                  as List<StageInfo>,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$AziendaDetailResponseImpl implements _AziendaDetailResponse {
  const _$AziendaDetailResponseImpl({
    required this.id,
    required this.ragioneSociale,
    this.pIva,
    this.sedeLegale,
    this.referente,
    this.telefono,
    this.email,
    final List<TutorAziendaleInfo> tutorAziendali = const [],
    final List<StageInfo> stage = const [],
  }) : _tutorAziendali = tutorAziendali,
       _stage = stage;

  factory _$AziendaDetailResponseImpl.fromJson(Map<String, dynamic> json) =>
      _$$AziendaDetailResponseImplFromJson(json);

  @override
  final int id;
  @override
  final String ragioneSociale;
  @override
  final String? pIva;
  @override
  final String? sedeLegale;
  @override
  final String? referente;
  @override
  final String? telefono;
  @override
  final String? email;
  final List<TutorAziendaleInfo> _tutorAziendali;
  @override
  @JsonKey()
  List<TutorAziendaleInfo> get tutorAziendali {
    if (_tutorAziendali is EqualUnmodifiableListView) return _tutorAziendali;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_tutorAziendali);
  }

  final List<StageInfo> _stage;
  @override
  @JsonKey()
  List<StageInfo> get stage {
    if (_stage is EqualUnmodifiableListView) return _stage;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_stage);
  }

  @override
  String toString() {
    return 'AziendaDetailResponse(id: $id, ragioneSociale: $ragioneSociale, pIva: $pIva, sedeLegale: $sedeLegale, referente: $referente, telefono: $telefono, email: $email, tutorAziendali: $tutorAziendali, stage: $stage)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$AziendaDetailResponseImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.ragioneSociale, ragioneSociale) ||
                other.ragioneSociale == ragioneSociale) &&
            (identical(other.pIva, pIva) || other.pIva == pIva) &&
            (identical(other.sedeLegale, sedeLegale) ||
                other.sedeLegale == sedeLegale) &&
            (identical(other.referente, referente) ||
                other.referente == referente) &&
            (identical(other.telefono, telefono) ||
                other.telefono == telefono) &&
            (identical(other.email, email) || other.email == email) &&
            const DeepCollectionEquality().equals(
              other._tutorAziendali,
              _tutorAziendali,
            ) &&
            const DeepCollectionEquality().equals(other._stage, _stage));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    ragioneSociale,
    pIva,
    sedeLegale,
    referente,
    telefono,
    email,
    const DeepCollectionEquality().hash(_tutorAziendali),
    const DeepCollectionEquality().hash(_stage),
  );

  /// Create a copy of AziendaDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$AziendaDetailResponseImplCopyWith<_$AziendaDetailResponseImpl>
  get copyWith =>
      __$$AziendaDetailResponseImplCopyWithImpl<_$AziendaDetailResponseImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$AziendaDetailResponseImplToJson(this);
  }
}

abstract class _AziendaDetailResponse implements AziendaDetailResponse {
  const factory _AziendaDetailResponse({
    required final int id,
    required final String ragioneSociale,
    final String? pIva,
    final String? sedeLegale,
    final String? referente,
    final String? telefono,
    final String? email,
    final List<TutorAziendaleInfo> tutorAziendali,
    final List<StageInfo> stage,
  }) = _$AziendaDetailResponseImpl;

  factory _AziendaDetailResponse.fromJson(Map<String, dynamic> json) =
      _$AziendaDetailResponseImpl.fromJson;

  @override
  int get id;
  @override
  String get ragioneSociale;
  @override
  String? get pIva;
  @override
  String? get sedeLegale;
  @override
  String? get referente;
  @override
  String? get telefono;
  @override
  String? get email;
  @override
  List<TutorAziendaleInfo> get tutorAziendali;
  @override
  List<StageInfo> get stage;

  /// Create a copy of AziendaDetailResponse
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$AziendaDetailResponseImplCopyWith<_$AziendaDetailResponseImpl>
  get copyWith => throw _privateConstructorUsedError;
}

TutorAziendaleInfo _$TutorAziendaleInfoFromJson(Map<String, dynamic> json) {
  return _TutorAziendaleInfo.fromJson(json);
}

/// @nodoc
mixin _$TutorAziendaleInfo {
  int get id => throw _privateConstructorUsedError;
  String get nome => throw _privateConstructorUsedError;
  String get cognome => throw _privateConstructorUsedError;

  /// Serializes this TutorAziendaleInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of TutorAziendaleInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $TutorAziendaleInfoCopyWith<TutorAziendaleInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $TutorAziendaleInfoCopyWith<$Res> {
  factory $TutorAziendaleInfoCopyWith(
    TutorAziendaleInfo value,
    $Res Function(TutorAziendaleInfo) then,
  ) = _$TutorAziendaleInfoCopyWithImpl<$Res, TutorAziendaleInfo>;
  @useResult
  $Res call({int id, String nome, String cognome});
}

/// @nodoc
class _$TutorAziendaleInfoCopyWithImpl<$Res, $Val extends TutorAziendaleInfo>
    implements $TutorAziendaleInfoCopyWith<$Res> {
  _$TutorAziendaleInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of TutorAziendaleInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? nome = null, Object? cognome = null}) {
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
            cognome: null == cognome
                ? _value.cognome
                : cognome // ignore: cast_nullable_to_non_nullable
                      as String,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$TutorAziendaleInfoImplCopyWith<$Res>
    implements $TutorAziendaleInfoCopyWith<$Res> {
  factory _$$TutorAziendaleInfoImplCopyWith(
    _$TutorAziendaleInfoImpl value,
    $Res Function(_$TutorAziendaleInfoImpl) then,
  ) = __$$TutorAziendaleInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({int id, String nome, String cognome});
}

/// @nodoc
class __$$TutorAziendaleInfoImplCopyWithImpl<$Res>
    extends _$TutorAziendaleInfoCopyWithImpl<$Res, _$TutorAziendaleInfoImpl>
    implements _$$TutorAziendaleInfoImplCopyWith<$Res> {
  __$$TutorAziendaleInfoImplCopyWithImpl(
    _$TutorAziendaleInfoImpl _value,
    $Res Function(_$TutorAziendaleInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of TutorAziendaleInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({Object? id = null, Object? nome = null, Object? cognome = null}) {
    return _then(
      _$TutorAziendaleInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        nome: null == nome
            ? _value.nome
            : nome // ignore: cast_nullable_to_non_nullable
                  as String,
        cognome: null == cognome
            ? _value.cognome
            : cognome // ignore: cast_nullable_to_non_nullable
                  as String,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$TutorAziendaleInfoImpl implements _TutorAziendaleInfo {
  const _$TutorAziendaleInfoImpl({
    required this.id,
    required this.nome,
    required this.cognome,
  });

  factory _$TutorAziendaleInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$TutorAziendaleInfoImplFromJson(json);

  @override
  final int id;
  @override
  final String nome;
  @override
  final String cognome;

  @override
  String toString() {
    return 'TutorAziendaleInfo(id: $id, nome: $nome, cognome: $cognome)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$TutorAziendaleInfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.nome, nome) || other.nome == nome) &&
            (identical(other.cognome, cognome) || other.cognome == cognome));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(runtimeType, id, nome, cognome);

  /// Create a copy of TutorAziendaleInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$TutorAziendaleInfoImplCopyWith<_$TutorAziendaleInfoImpl> get copyWith =>
      __$$TutorAziendaleInfoImplCopyWithImpl<_$TutorAziendaleInfoImpl>(
        this,
        _$identity,
      );

  @override
  Map<String, dynamic> toJson() {
    return _$$TutorAziendaleInfoImplToJson(this);
  }
}

abstract class _TutorAziendaleInfo implements TutorAziendaleInfo {
  const factory _TutorAziendaleInfo({
    required final int id,
    required final String nome,
    required final String cognome,
  }) = _$TutorAziendaleInfoImpl;

  factory _TutorAziendaleInfo.fromJson(Map<String, dynamic> json) =
      _$TutorAziendaleInfoImpl.fromJson;

  @override
  int get id;
  @override
  String get nome;
  @override
  String get cognome;

  /// Create a copy of TutorAziendaleInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$TutorAziendaleInfoImplCopyWith<_$TutorAziendaleInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

StageInfo _$StageInfoFromJson(Map<String, dynamic> json) {
  return _StageInfo.fromJson(json);
}

/// @nodoc
mixin _$StageInfo {
  int get id => throw _privateConstructorUsedError;
  String get stato => throw _privateConstructorUsedError;
  String get dataInizio => throw _privateConstructorUsedError;
  String? get dataFine => throw _privateConstructorUsedError;
  int? get oreTotali => throw _privateConstructorUsedError;
  int? get tutorAziendaleId => throw _privateConstructorUsedError;
  int get studenteId => throw _privateConstructorUsedError;
  String get studenteNome => throw _privateConstructorUsedError;
  String get studenteCognome => throw _privateConstructorUsedError;
  int? get annoCorso => throw _privateConstructorUsedError;

  /// Serializes this StageInfo to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of StageInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $StageInfoCopyWith<StageInfo> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $StageInfoCopyWith<$Res> {
  factory $StageInfoCopyWith(StageInfo value, $Res Function(StageInfo) then) =
      _$StageInfoCopyWithImpl<$Res, StageInfo>;
  @useResult
  $Res call({
    int id,
    String stato,
    String dataInizio,
    String? dataFine,
    int? oreTotali,
    int? tutorAziendaleId,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int? annoCorso,
  });
}

/// @nodoc
class _$StageInfoCopyWithImpl<$Res, $Val extends StageInfo>
    implements $StageInfoCopyWith<$Res> {
  _$StageInfoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of StageInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stato = null,
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
    Object? tutorAziendaleId = freezed,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? annoCorso = freezed,
  }) {
    return _then(
      _value.copyWith(
            id: null == id
                ? _value.id
                : id // ignore: cast_nullable_to_non_nullable
                      as int,
            stato: null == stato
                ? _value.stato
                : stato // ignore: cast_nullable_to_non_nullable
                      as String,
            dataInizio: null == dataInizio
                ? _value.dataInizio
                : dataInizio // ignore: cast_nullable_to_non_nullable
                      as String,
            dataFine: freezed == dataFine
                ? _value.dataFine
                : dataFine // ignore: cast_nullable_to_non_nullable
                      as String?,
            oreTotali: freezed == oreTotali
                ? _value.oreTotali
                : oreTotali // ignore: cast_nullable_to_non_nullable
                      as int?,
            tutorAziendaleId: freezed == tutorAziendaleId
                ? _value.tutorAziendaleId
                : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                      as int?,
            studenteId: null == studenteId
                ? _value.studenteId
                : studenteId // ignore: cast_nullable_to_non_nullable
                      as int,
            studenteNome: null == studenteNome
                ? _value.studenteNome
                : studenteNome // ignore: cast_nullable_to_non_nullable
                      as String,
            studenteCognome: null == studenteCognome
                ? _value.studenteCognome
                : studenteCognome // ignore: cast_nullable_to_non_nullable
                      as String,
            annoCorso: freezed == annoCorso
                ? _value.annoCorso
                : annoCorso // ignore: cast_nullable_to_non_nullable
                      as int?,
          )
          as $Val,
    );
  }
}

/// @nodoc
abstract class _$$StageInfoImplCopyWith<$Res>
    implements $StageInfoCopyWith<$Res> {
  factory _$$StageInfoImplCopyWith(
    _$StageInfoImpl value,
    $Res Function(_$StageInfoImpl) then,
  ) = __$$StageInfoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call({
    int id,
    String stato,
    String dataInizio,
    String? dataFine,
    int? oreTotali,
    int? tutorAziendaleId,
    int studenteId,
    String studenteNome,
    String studenteCognome,
    int? annoCorso,
  });
}

/// @nodoc
class __$$StageInfoImplCopyWithImpl<$Res>
    extends _$StageInfoCopyWithImpl<$Res, _$StageInfoImpl>
    implements _$$StageInfoImplCopyWith<$Res> {
  __$$StageInfoImplCopyWithImpl(
    _$StageInfoImpl _value,
    $Res Function(_$StageInfoImpl) _then,
  ) : super(_value, _then);

  /// Create a copy of StageInfo
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? id = null,
    Object? stato = null,
    Object? dataInizio = null,
    Object? dataFine = freezed,
    Object? oreTotali = freezed,
    Object? tutorAziendaleId = freezed,
    Object? studenteId = null,
    Object? studenteNome = null,
    Object? studenteCognome = null,
    Object? annoCorso = freezed,
  }) {
    return _then(
      _$StageInfoImpl(
        id: null == id
            ? _value.id
            : id // ignore: cast_nullable_to_non_nullable
                  as int,
        stato: null == stato
            ? _value.stato
            : stato // ignore: cast_nullable_to_non_nullable
                  as String,
        dataInizio: null == dataInizio
            ? _value.dataInizio
            : dataInizio // ignore: cast_nullable_to_non_nullable
                  as String,
        dataFine: freezed == dataFine
            ? _value.dataFine
            : dataFine // ignore: cast_nullable_to_non_nullable
                  as String?,
        oreTotali: freezed == oreTotali
            ? _value.oreTotali
            : oreTotali // ignore: cast_nullable_to_non_nullable
                  as int?,
        tutorAziendaleId: freezed == tutorAziendaleId
            ? _value.tutorAziendaleId
            : tutorAziendaleId // ignore: cast_nullable_to_non_nullable
                  as int?,
        studenteId: null == studenteId
            ? _value.studenteId
            : studenteId // ignore: cast_nullable_to_non_nullable
                  as int,
        studenteNome: null == studenteNome
            ? _value.studenteNome
            : studenteNome // ignore: cast_nullable_to_non_nullable
                  as String,
        studenteCognome: null == studenteCognome
            ? _value.studenteCognome
            : studenteCognome // ignore: cast_nullable_to_non_nullable
                  as String,
        annoCorso: freezed == annoCorso
            ? _value.annoCorso
            : annoCorso // ignore: cast_nullable_to_non_nullable
                  as int?,
      ),
    );
  }
}

/// @nodoc
@JsonSerializable()
class _$StageInfoImpl implements _StageInfo {
  const _$StageInfoImpl({
    required this.id,
    required this.stato,
    required this.dataInizio,
    this.dataFine,
    this.oreTotali,
    this.tutorAziendaleId,
    required this.studenteId,
    required this.studenteNome,
    required this.studenteCognome,
    this.annoCorso,
  });

  factory _$StageInfoImpl.fromJson(Map<String, dynamic> json) =>
      _$$StageInfoImplFromJson(json);

  @override
  final int id;
  @override
  final String stato;
  @override
  final String dataInizio;
  @override
  final String? dataFine;
  @override
  final int? oreTotali;
  @override
  final int? tutorAziendaleId;
  @override
  final int studenteId;
  @override
  final String studenteNome;
  @override
  final String studenteCognome;
  @override
  final int? annoCorso;

  @override
  String toString() {
    return 'StageInfo(id: $id, stato: $stato, dataInizio: $dataInizio, dataFine: $dataFine, oreTotali: $oreTotali, tutorAziendaleId: $tutorAziendaleId, studenteId: $studenteId, studenteNome: $studenteNome, studenteCognome: $studenteCognome, annoCorso: $annoCorso)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$StageInfoImpl &&
            (identical(other.id, id) || other.id == id) &&
            (identical(other.stato, stato) || other.stato == stato) &&
            (identical(other.dataInizio, dataInizio) ||
                other.dataInizio == dataInizio) &&
            (identical(other.dataFine, dataFine) ||
                other.dataFine == dataFine) &&
            (identical(other.oreTotali, oreTotali) ||
                other.oreTotali == oreTotali) &&
            (identical(other.tutorAziendaleId, tutorAziendaleId) ||
                other.tutorAziendaleId == tutorAziendaleId) &&
            (identical(other.studenteId, studenteId) ||
                other.studenteId == studenteId) &&
            (identical(other.studenteNome, studenteNome) ||
                other.studenteNome == studenteNome) &&
            (identical(other.studenteCognome, studenteCognome) ||
                other.studenteCognome == studenteCognome) &&
            (identical(other.annoCorso, annoCorso) ||
                other.annoCorso == annoCorso));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
    runtimeType,
    id,
    stato,
    dataInizio,
    dataFine,
    oreTotali,
    tutorAziendaleId,
    studenteId,
    studenteNome,
    studenteCognome,
    annoCorso,
  );

  /// Create a copy of StageInfo
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$StageInfoImplCopyWith<_$StageInfoImpl> get copyWith =>
      __$$StageInfoImplCopyWithImpl<_$StageInfoImpl>(this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$StageInfoImplToJson(this);
  }
}

abstract class _StageInfo implements StageInfo {
  const factory _StageInfo({
    required final int id,
    required final String stato,
    required final String dataInizio,
    final String? dataFine,
    final int? oreTotali,
    final int? tutorAziendaleId,
    required final int studenteId,
    required final String studenteNome,
    required final String studenteCognome,
    final int? annoCorso,
  }) = _$StageInfoImpl;

  factory _StageInfo.fromJson(Map<String, dynamic> json) =
      _$StageInfoImpl.fromJson;

  @override
  int get id;
  @override
  String get stato;
  @override
  String get dataInizio;
  @override
  String? get dataFine;
  @override
  int? get oreTotali;
  @override
  int? get tutorAziendaleId;
  @override
  int get studenteId;
  @override
  String get studenteNome;
  @override
  String get studenteCognome;
  @override
  int? get annoCorso;

  /// Create a copy of StageInfo
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$StageInfoImplCopyWith<_$StageInfoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
