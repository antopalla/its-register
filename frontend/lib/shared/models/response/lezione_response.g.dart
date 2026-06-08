// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lezione_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LezioneResponseImpl _$$LezioneResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LezioneResponseImpl(
  id: (json['id'] as num).toInt(),
  data: json['data'] as String,
  orarioInizio: const LocalTimeConverter().fromJson(
    json['orarioInizio'] as String,
  ),
  orarioFine: const LocalTimeConverter().fromJson(json['orarioFine'] as String),
  argomento: json['argomento'] as String,
  esercizi: json['esercizi'] as String?,
  stato: json['stato'] as String,
  moduloId: (json['moduloId'] as num).toInt(),
  moduloNome: json['moduloNome'] as String,
  moduloOreTotali: (json['moduloOreTotali'] as num).toInt(),
  edizioneId: (json['edizioneId'] as num).toInt(),
  edizioneNome: json['edizioneNome'] as String,
  oreAssenzaPersonale: (json['oreAssenzaPersonale'] as num?)?.toDouble(),
);

Map<String, dynamic> _$$LezioneResponseImplToJson(
  _$LezioneResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'data': instance.data,
  'orarioInizio': const LocalTimeConverter().toJson(instance.orarioInizio),
  'orarioFine': const LocalTimeConverter().toJson(instance.orarioFine),
  'argomento': instance.argomento,
  'esercizi': instance.esercizi,
  'stato': instance.stato,
  'moduloId': instance.moduloId,
  'moduloNome': instance.moduloNome,
  'moduloOreTotali': instance.moduloOreTotali,
  'edizioneId': instance.edizioneId,
  'edizioneNome': instance.edizioneNome,
  'oreAssenzaPersonale': instance.oreAssenzaPersonale,
};
