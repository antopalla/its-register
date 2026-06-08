// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'finanziamento_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FinanziamentoRequestImpl _$$FinanziamentoRequestImplFromJson(
  Map<String, dynamic> json,
) => _$FinanziamentoRequestImpl(
  codiceBando: json['codiceBando'] as String,
  anno: (json['anno'] as num).toInt(),
  importo: (json['importo'] as num?)?.toDouble(),
  ente: $enumDecode(_$EnteFinanziamentoEnumMap, json['ente']),
  descrizione: json['descrizione'] as String?,
);

Map<String, dynamic> _$$FinanziamentoRequestImplToJson(
  _$FinanziamentoRequestImpl instance,
) => <String, dynamic>{
  'codiceBando': instance.codiceBando,
  'anno': instance.anno,
  'importo': instance.importo,
  'ente': _$EnteFinanziamentoEnumMap[instance.ente]!,
  'descrizione': instance.descrizione,
};

const _$EnteFinanziamentoEnumMap = {
  EnteFinanziamento.pnrr: 'PNRR',
  EnteFinanziamento.fse: 'FSE',
  EnteFinanziamento.regione: 'REGIONE',
  EnteFinanziamento.altro: 'ALTRO',
};
