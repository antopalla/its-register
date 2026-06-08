// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'conversazione_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ConversazioneRequestImpl _$$ConversazioneRequestImplFromJson(
  Map<String, dynamic> json,
) => _$ConversazioneRequestImpl(
  tipo: $enumDecode(_$TipoConversazioneEnumMap, json['tipo']),
  nome: json['nome'] as String?,
  partecipantiIds: (json['partecipantiIds'] as List<dynamic>?)
      ?.map((e) => (e as num).toInt())
      .toList(),
);

Map<String, dynamic> _$$ConversazioneRequestImplToJson(
  _$ConversazioneRequestImpl instance,
) => <String, dynamic>{
  'tipo': _$TipoConversazioneEnumMap[instance.tipo]!,
  'nome': instance.nome,
  'partecipantiIds': instance.partecipantiIds,
};

const _$TipoConversazioneEnumMap = {
  TipoConversazione.diretta: 'DIRETTA',
  TipoConversazione.gruppo: 'GRUPPO',
};
