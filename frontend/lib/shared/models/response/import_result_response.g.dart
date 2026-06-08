// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_result_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ImportResultResponseImpl _$$ImportResultResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ImportResultResponseImpl(
  totaleRighe: (json['totaleRighe'] as num).toInt(),
  importati: (json['importati'] as num).toInt(),
  errori: (json['errori'] as List<dynamic>)
      .map((e) => ImportErrorDetail.fromJson(e as Map<String, dynamic>))
      .toList(),
  avvertimenti:
      (json['avvertimenti'] as List<dynamic>?)
          ?.map((e) => ImportWarningDetail.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  zipUrlPersonale: json['zipUrlPersonale'] as String?,
  zipUrlStudenti: json['zipUrlStudenti'] as String?,
);

Map<String, dynamic> _$$ImportResultResponseImplToJson(
  _$ImportResultResponseImpl instance,
) => <String, dynamic>{
  'totaleRighe': instance.totaleRighe,
  'importati': instance.importati,
  'errori': instance.errori,
  'avvertimenti': instance.avvertimenti,
  'zipUrlPersonale': instance.zipUrlPersonale,
  'zipUrlStudenti': instance.zipUrlStudenti,
};
