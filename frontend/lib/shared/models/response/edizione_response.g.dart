// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edizione_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EdizioneResponseImpl _$$EdizioneResponseImplFromJson(
  Map<String, dynamic> json,
) => _$EdizioneResponseImpl(
  id: (json['id'] as num).toInt(),
  nome: json['nome'] as String,
  annoAccademico: json['annoAccademico'] as String,
  stato: json['stato'] as String,
  finanziamentoId: (json['finanziamentoId'] as num?)?.toInt(),
  finanziamentoCodiceBando: json['finanziamentoCodiceBando'] as String?,
);

Map<String, dynamic> _$$EdizioneResponseImplToJson(
  _$EdizioneResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'nome': instance.nome,
  'annoAccademico': instance.annoAccademico,
  'stato': instance.stato,
  'finanziamentoId': instance.finanziamentoId,
  'finanziamentoCodiceBando': instance.finanziamentoCodiceBando,
};
