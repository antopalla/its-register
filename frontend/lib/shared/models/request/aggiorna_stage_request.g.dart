// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aggiorna_stage_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AggiornaStageRequestImpl _$$AggiornaStageRequestImplFromJson(
  Map<String, dynamic> json,
) => _$AggiornaStageRequestImpl(
  dataInizio: json['dataInizio'] as String,
  dataFine: json['dataFine'] as String?,
  oreTotali: (json['oreTotali'] as num?)?.toInt(),
  tutorAziendaleId: (json['tutorAziendaleId'] as num?)?.toInt(),
);

Map<String, dynamic> _$$AggiornaStageRequestImplToJson(
  _$AggiornaStageRequestImpl instance,
) => <String, dynamic>{
  'dataInizio': instance.dataInizio,
  'dataFine': instance.dataFine,
  'oreTotali': instance.oreTotali,
  'tutorAziendaleId': instance.tutorAziendaleId,
};
