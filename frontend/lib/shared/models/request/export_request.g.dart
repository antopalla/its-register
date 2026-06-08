// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExportRequestImpl _$$ExportRequestImplFromJson(Map<String, dynamic> json) =>
    _$ExportRequestImpl(
      tipo: $enumDecode(_$TipoExportEnumMap, json['tipo']),
      edizioneId: (json['edizioneId'] as num).toInt(),
      mese: (json['mese'] as num?)?.toInt(),
      anno: (json['anno'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$ExportRequestImplToJson(_$ExportRequestImpl instance) =>
    <String, dynamic>{
      'tipo': _$TipoExportEnumMap[instance.tipo]!,
      'edizioneId': instance.edizioneId,
      'mese': instance.mese,
      'anno': instance.anno,
    };

const _$TipoExportEnumMap = {
  TipoExport.presenzeMensili: 'PRESENZE_MENSILI',
  TipoExport.riepilogoDocenti: 'RIEPILOGO_DOCENTI',
  TipoExport.calendario: 'CALENDARIO',
};
