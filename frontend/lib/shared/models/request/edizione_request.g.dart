// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edizione_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EdizioneRequestImpl _$$EdizioneRequestImplFromJson(
  Map<String, dynamic> json,
) => _$EdizioneRequestImpl(
  nome: json['nome'] as String,
  annoAccademico: json['annoAccademico'] as String,
  stato: $enumDecode(_$StatoEdizioneEnumMap, json['stato']),
  finanziamentoId: (json['finanziamentoId'] as num?)?.toInt(),
);

Map<String, dynamic> _$$EdizioneRequestImplToJson(
  _$EdizioneRequestImpl instance,
) => <String, dynamic>{
  'nome': instance.nome,
  'annoAccademico': instance.annoAccademico,
  'stato': _$StatoEdizioneEnumMap[instance.stato]!,
  'finanziamentoId': instance.finanziamentoId,
};

const _$StatoEdizioneEnumMap = {
  StatoEdizione.attiva: 'ATTIVA',
  StatoEdizione.conclusa: 'CONCLUSA',
  StatoEdizione.archiviata: 'ARCHIVIATA',
};
