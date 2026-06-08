// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'diario_bordo_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DiarioBordoRequestImpl _$$DiarioBordoRequestImplFromJson(
  Map<String, dynamic> json,
) => _$DiarioBordoRequestImpl(
  data: json['data'] as String,
  attivita: json['attivita'] as String,
  orarioInizio: const NullableLocalTimeConverter().fromJson(
    json['orarioInizio'] as String?,
  ),
  orarioFine: const NullableLocalTimeConverter().fromJson(
    json['orarioFine'] as String?,
  ),
);

Map<String, dynamic> _$$DiarioBordoRequestImplToJson(
  _$DiarioBordoRequestImpl instance,
) => <String, dynamic>{
  'data': instance.data,
  'attivita': instance.attivita,
  'orarioInizio': const NullableLocalTimeConverter().toJson(
    instance.orarioInizio,
  ),
  'orarioFine': const NullableLocalTimeConverter().toJson(instance.orarioFine),
};
