// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lezione_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LezioneRequestImpl _$$LezioneRequestImplFromJson(Map<String, dynamic> json) =>
    _$LezioneRequestImpl(
      moduloId: (json['moduloId'] as num).toInt(),
      edizioneId: (json['edizioneId'] as num).toInt(),
      data: json['data'] as String,
      orarioInizio: json['orarioInizio'] as String,
      orarioFine: json['orarioFine'] as String,
      argomento: json['argomento'] as String,
      esercizi: json['esercizi'] as String?,
    );

Map<String, dynamic> _$$LezioneRequestImplToJson(
  _$LezioneRequestImpl instance,
) => <String, dynamic>{
  'moduloId': instance.moduloId,
  'edizioneId': instance.edizioneId,
  'data': instance.data,
  'orarioInizio': instance.orarioInizio,
  'orarioFine': instance.orarioFine,
  'argomento': instance.argomento,
  'esercizi': instance.esercizi,
};
