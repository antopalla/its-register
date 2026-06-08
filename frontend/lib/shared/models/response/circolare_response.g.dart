// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'circolare_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CircolareResponseImpl _$$CircolareResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CircolareResponseImpl(
  id: (json['id'] as num).toInt(),
  titolo: json['titolo'] as String,
  corpo: json['corpo'] as String,
  dataPubblicazione: json['dataPubblicazione'] as String,
  priorita: json['priorita'] as String,
  autoreId: (json['autoreId'] as num).toInt(),
  autoreUsername: json['autoreUsername'] as String,
  autoreNome: json['autoreNome'] as String,
  autoreCognome: json['autoreCognome'] as String,
);

Map<String, dynamic> _$$CircolareResponseImplToJson(
  _$CircolareResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'titolo': instance.titolo,
  'corpo': instance.corpo,
  'dataPubblicazione': instance.dataPubblicazione,
  'priorita': instance.priorita,
  'autoreId': instance.autoreId,
  'autoreUsername': instance.autoreUsername,
  'autoreNome': instance.autoreNome,
  'autoreCognome': instance.autoreCognome,
};
