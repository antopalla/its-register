// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'iscrizione_edizione_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$IscrizioneEdizioneResponseImpl _$$IscrizioneEdizioneResponseImplFromJson(
  Map<String, dynamic> json,
) => _$IscrizioneEdizioneResponseImpl(
  id: (json['id'] as num).toInt(),
  stato: json['stato'] as String,
  dataIscrizione: json['dataIscrizione'] as String,
  dataFine: json['dataFine'] as String?,
  motivoFine: json['motivoFine'] as String?,
  studenteId: (json['studenteId'] as num).toInt(),
  studenteNome: json['studenteNome'] as String,
  studenteCognome: json['studenteCognome'] as String,
  edizioneId: (json['edizioneId'] as num).toInt(),
  edizioneNome: json['edizioneNome'] as String,
);

Map<String, dynamic> _$$IscrizioneEdizioneResponseImplToJson(
  _$IscrizioneEdizioneResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'stato': instance.stato,
  'dataIscrizione': instance.dataIscrizione,
  'dataFine': instance.dataFine,
  'motivoFine': instance.motivoFine,
  'studenteId': instance.studenteId,
  'studenteNome': instance.studenteNome,
  'studenteCognome': instance.studenteCognome,
  'edizioneId': instance.edizioneId,
  'edizioneNome': instance.edizioneNome,
};
