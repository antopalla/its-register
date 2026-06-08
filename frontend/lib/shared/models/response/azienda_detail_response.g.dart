// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'azienda_detail_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AziendaDetailResponseImpl _$$AziendaDetailResponseImplFromJson(
  Map<String, dynamic> json,
) => _$AziendaDetailResponseImpl(
  id: (json['id'] as num).toInt(),
  ragioneSociale: json['ragioneSociale'] as String,
  pIva: json['pIva'] as String?,
  sedeLegale: json['sedeLegale'] as String?,
  referente: json['referente'] as String?,
  telefono: json['telefono'] as String?,
  email: json['email'] as String?,
  tutorAziendali:
      (json['tutorAziendali'] as List<dynamic>?)
          ?.map((e) => TutorAziendaleInfo.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  stage:
      (json['stage'] as List<dynamic>?)
          ?.map((e) => StageInfo.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$$AziendaDetailResponseImplToJson(
  _$AziendaDetailResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'ragioneSociale': instance.ragioneSociale,
  'pIva': instance.pIva,
  'sedeLegale': instance.sedeLegale,
  'referente': instance.referente,
  'telefono': instance.telefono,
  'email': instance.email,
  'tutorAziendali': instance.tutorAziendali,
  'stage': instance.stage,
};

_$TutorAziendaleInfoImpl _$$TutorAziendaleInfoImplFromJson(
  Map<String, dynamic> json,
) => _$TutorAziendaleInfoImpl(
  id: (json['id'] as num).toInt(),
  nome: json['nome'] as String,
  cognome: json['cognome'] as String,
);

Map<String, dynamic> _$$TutorAziendaleInfoImplToJson(
  _$TutorAziendaleInfoImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'nome': instance.nome,
  'cognome': instance.cognome,
};

_$StageInfoImpl _$$StageInfoImplFromJson(Map<String, dynamic> json) =>
    _$StageInfoImpl(
      id: (json['id'] as num).toInt(),
      stato: json['stato'] as String,
      dataInizio: json['dataInizio'] as String,
      dataFine: json['dataFine'] as String?,
      oreTotali: (json['oreTotali'] as num?)?.toInt(),
      tutorAziendaleId: (json['tutorAziendaleId'] as num?)?.toInt(),
      studenteId: (json['studenteId'] as num).toInt(),
      studenteNome: json['studenteNome'] as String,
      studenteCognome: json['studenteCognome'] as String,
      annoCorso: (json['annoCorso'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$StageInfoImplToJson(_$StageInfoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'stato': instance.stato,
      'dataInizio': instance.dataInizio,
      'dataFine': instance.dataFine,
      'oreTotali': instance.oreTotali,
      'tutorAziendaleId': instance.tutorAziendaleId,
      'studenteId': instance.studenteId,
      'studenteNome': instance.studenteNome,
      'studenteCognome': instance.studenteCognome,
      'annoCorso': instance.annoCorso,
    };
