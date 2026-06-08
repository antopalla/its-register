// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversazione_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConversazioneResponseImpl _$$ConversazioneResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ConversazioneResponseImpl(
  id: (json['id'] as num).toInt(),
  tipo: json['tipo'] as String,
  nome: json['nome'] as String?,
  dataCreazione: json['dataCreazione'] as String,
  ultimoMessaggioTimestamp: json['ultimoMessaggioTimestamp'] as String?,
  creatoId: (json['creatoId'] as num).toInt(),
  creatoreUsername: json['creatoreUsername'] as String,
  partecipanti: (json['partecipanti'] as List<dynamic>)
      .map((e) => UtenteRidottoResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$ConversazioneResponseImplToJson(
  _$ConversazioneResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'tipo': instance.tipo,
  'nome': instance.nome,
  'dataCreazione': instance.dataCreazione,
  'ultimoMessaggioTimestamp': instance.ultimoMessaggioTimestamp,
  'creatoId': instance.creatoId,
  'creatoreUsername': instance.creatoreUsername,
  'partecipanti': instance.partecipanti,
};
