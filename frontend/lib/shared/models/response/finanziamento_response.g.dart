// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finanziamento_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinanziamentoResponseImpl _$$FinanziamentoResponseImplFromJson(
  Map<String, dynamic> json,
) => _$FinanziamentoResponseImpl(
  id: (json['id'] as num).toInt(),
  codiceBando: json['codiceBando'] as String,
  anno: (json['anno'] as num).toInt(),
  importo: (json['importo'] as num?)?.toDouble(),
  ente: json['ente'] as String,
  descrizione: json['descrizione'] as String?,
);

Map<String, dynamic> _$$FinanziamentoResponseImplToJson(
  _$FinanziamentoResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'codiceBando': instance.codiceBando,
  'anno': instance.anno,
  'importo': instance.importo,
  'ente': instance.ente,
  'descrizione': instance.descrizione,
};
