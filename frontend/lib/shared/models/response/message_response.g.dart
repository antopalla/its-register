// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageResponseImpl _$$MessageResponseImplFromJson(
  Map<String, dynamic> json,
) => _$MessageResponseImpl(
  id: (json['id'] as num).toInt(),
  conversazioneId: (json['conversazioneId'] as num).toInt(),
  mittenteId: (json['mittenteId'] as num).toInt(),
  mittenteUsername: json['mittenteUsername'] as String,
  testo: json['testo'] as String,
  timestamp: json['timestamp'] as String,
  letto: json['letto'] as bool,
);

Map<String, dynamic> _$$MessageResponseImplToJson(
  _$MessageResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'conversazioneId': instance.conversazioneId,
  'mittenteId': instance.mittenteId,
  'mittenteUsername': instance.mittenteUsername,
  'testo': instance.testo,
  'timestamp': instance.timestamp,
  'letto': instance.letto,
};
