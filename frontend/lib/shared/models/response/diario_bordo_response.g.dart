// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diario_bordo_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DiarioBordoResponseImpl _$$DiarioBordoResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DiarioBordoResponseImpl(
  id: (json['id'] as num).toInt(),
  data: json['data'] as String,
  attivita: json['attivita'] as String,
  orarioInizio: const NullableLocalTimeConverter().fromJson(
    json['orarioInizio'] as String?,
  ),
  orarioFine: const NullableLocalTimeConverter().fromJson(
    json['orarioFine'] as String?,
  ),
  stato: json['stato'] as String,
  osservazioni: json['osservazioni'] as String?,
  stageId: (json['stageId'] as num).toInt(),
);

Map<String, dynamic> _$$DiarioBordoResponseImplToJson(
  _$DiarioBordoResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'data': instance.data,
  'attivita': instance.attivita,
  'orarioInizio': const NullableLocalTimeConverter().toJson(
    instance.orarioInizio,
  ),
  'orarioFine': const NullableLocalTimeConverter().toJson(instance.orarioFine),
  'stato': instance.stato,
  'osservazioni': instance.osservazioni,
  'stageId': instance.stageId,
};
