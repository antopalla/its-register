// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presenza_stage_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PresenzaStageResponseImpl _$$PresenzaStageResponseImplFromJson(
  Map<String, dynamic> json,
) => _$PresenzaStageResponseImpl(
  id: (json['id'] as num).toInt(),
  data: json['data'] as String,
  firmata: json['firmata'] as bool,
  presente: json['presente'] as bool,
  orarioIngresso: const NullableLocalTimeConverter().fromJson(
    json['orarioIngresso'] as String?,
  ),
  orarioUscita: const NullableLocalTimeConverter().fromJson(
    json['orarioUscita'] as String?,
  ),
  note: json['note'] as String?,
  stageId: (json['stageId'] as num).toInt(),
);

Map<String, dynamic> _$$PresenzaStageResponseImplToJson(
  _$PresenzaStageResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'data': instance.data,
  'firmata': instance.firmata,
  'presente': instance.presente,
  'orarioIngresso': const NullableLocalTimeConverter().toJson(
    instance.orarioIngresso,
  ),
  'orarioUscita': const NullableLocalTimeConverter().toJson(
    instance.orarioUscita,
  ),
  'note': instance.note,
  'stageId': instance.stageId,
};
