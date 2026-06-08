// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'circolare_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CircolareRequestImpl _$$CircolareRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CircolareRequestImpl(
  titolo: json['titolo'] as String,
  corpo: json['corpo'] as String,
  priorita: $enumDecode(_$PrioritaEnumMap, json['priorita']),
  destinatari: (json['destinatari'] as List<dynamic>)
      .map(
        (e) => CircolareDestinatarioRequest.fromJson(e as Map<String, dynamic>),
      )
      .toList(),
);

Map<String, dynamic> _$$CircolareRequestImplToJson(
  _$CircolareRequestImpl instance,
) => <String, dynamic>{
  'titolo': instance.titolo,
  'corpo': instance.corpo,
  'priorita': _$PrioritaEnumMap[instance.priorita]!,
  'destinatari': instance.destinatari,
};

const _$PrioritaEnumMap = {
  Priorita.bassa: 'BASSA',
  Priorita.normale: 'NORMALE',
  Priorita.alta: 'ALTA',
  Priorita.urgente: 'URGENTE',
};
