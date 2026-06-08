// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presenza_stage_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PresenzaStageRequestImpl _$$PresenzaStageRequestImplFromJson(
  Map<String, dynamic> json,
) => _$PresenzaStageRequestImpl(
  data: json['data'] as String,
  presente: json['presente'] as bool,
  orarioIngresso: const NullableLocalTimeConverter().fromJson(
    json['orarioIngresso'] as String?,
  ),
  orarioUscita: const NullableLocalTimeConverter().fromJson(
    json['orarioUscita'] as String?,
  ),
  note: json['note'] as String?,
);

Map<String, dynamic> _$$PresenzaStageRequestImplToJson(
  _$PresenzaStageRequestImpl instance,
) => <String, dynamic>{
  'data': instance.data,
  'presente': instance.presente,
  'orarioIngresso': const NullableLocalTimeConverter().toJson(
    instance.orarioIngresso,
  ),
  'orarioUscita': const NullableLocalTimeConverter().toJson(
    instance.orarioUscita,
  ),
  'note': instance.note,
};
