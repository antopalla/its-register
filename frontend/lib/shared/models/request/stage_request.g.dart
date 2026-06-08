// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stage_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StageRequestImpl _$$StageRequestImplFromJson(Map<String, dynamic> json) =>
    _$StageRequestImpl(
      studenteId: (json['studenteId'] as num).toInt(),
      aziendaId: (json['aziendaId'] as num).toInt(),
      tutorAziendaleId: (json['tutorAziendaleId'] as num?)?.toInt(),
      dataInizio: json['dataInizio'] as String,
      dataFine: json['dataFine'] as String?,
      oreTotali: (json['oreTotali'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$StageRequestImplToJson(_$StageRequestImpl instance) =>
    <String, dynamic>{
      'studenteId': instance.studenteId,
      'aziendaId': instance.aziendaId,
      'tutorAziendaleId': instance.tutorAziendaleId,
      'dataInizio': instance.dataInizio,
      'dataFine': instance.dataFine,
      'oreTotali': instance.oreTotali,
    };
