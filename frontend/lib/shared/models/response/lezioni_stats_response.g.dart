// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'lezioni_stats_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$LezioniStatsResponseImpl _$$LezioniStatsResponseImplFromJson(
  Map<String, dynamic> json,
) => _$LezioniStatsResponseImpl(
  pianificate: (json['pianificate'] as num).toInt(),
  inCorso: (json['inCorso'] as num).toInt(),
  completate: (json['completate'] as num).toInt(),
);

Map<String, dynamic> _$$LezioniStatsResponseImplToJson(
  _$LezioniStatsResponseImpl instance,
) => <String, dynamic>{
  'pianificate': instance.pianificate,
  'inCorso': instance.inCorso,
  'completate': instance.completate,
};
