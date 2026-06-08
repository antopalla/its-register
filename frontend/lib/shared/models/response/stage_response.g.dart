// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StageResponseImpl _$$StageResponseImplFromJson(Map<String, dynamic> json) =>
    _$StageResponseImpl(
      id: (json['id'] as num).toInt(),
      dataInizio: json['dataInizio'] as String,
      dataFine: json['dataFine'] as String?,
      oreTotali: (json['oreTotali'] as num?)?.toInt(),
      stato: json['stato'] as String,
      studenteId: (json['studenteId'] as num).toInt(),
      studenteNome: json['studenteNome'] as String,
      studenteCognome: json['studenteCognome'] as String,
      aziendaId: (json['aziendaId'] as num).toInt(),
      aziendaNome: json['aziendaNome'] as String,
      tutorAziendaleId: (json['tutorAziendaleId'] as num?)?.toInt(),
      tutorAziendaleNome: json['tutorAziendaleNome'] as String?,
      oreEffettuate: (json['oreEffettuate'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$StageResponseImplToJson(_$StageResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'dataInizio': instance.dataInizio,
      'dataFine': instance.dataFine,
      'oreTotali': instance.oreTotali,
      'stato': instance.stato,
      'studenteId': instance.studenteId,
      'studenteNome': instance.studenteNome,
      'studenteCognome': instance.studenteCognome,
      'aziendaId': instance.aziendaId,
      'aziendaNome': instance.aziendaNome,
      'tutorAziendaleId': instance.tutorAziendaleId,
      'tutorAziendaleNome': instance.tutorAziendaleNome,
      'oreEffettuate': instance.oreEffettuate,
    };
