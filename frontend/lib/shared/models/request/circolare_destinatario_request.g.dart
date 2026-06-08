// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'circolare_destinatario_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CircolareDestinatarioRequestImpl _$$CircolareDestinatarioRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CircolareDestinatarioRequestImpl(
  tipo: $enumDecode(_$TipoDestinatarioEnumMap, json['tipo']),
  edizioneId: (json['edizioneId'] as num?)?.toInt(),
  ruolo: json['ruolo'] as String?,
  utenteId: (json['utenteId'] as num?)?.toInt(),
);

Map<String, dynamic> _$$CircolareDestinatarioRequestImplToJson(
  _$CircolareDestinatarioRequestImpl instance,
) => <String, dynamic>{
  'tipo': _$TipoDestinatarioEnumMap[instance.tipo]!,
  'edizioneId': instance.edizioneId,
  'ruolo': instance.ruolo,
  'utenteId': instance.utenteId,
};

const _$TipoDestinatarioEnumMap = {
  TipoDestinatario.tutti: 'TUTTI',
  TipoDestinatario.edizione: 'EDIZIONE',
  TipoDestinatario.ruolo: 'RUOLO',
  TipoDestinatario.utente: 'UTENTE',
};
