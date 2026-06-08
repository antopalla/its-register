// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'docente_modulo_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocenteModuloResponseImpl _$$DocenteModuloResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DocenteModuloResponseImpl(
  id: (json['id'] as num).toInt(),
  oreAssegnate: (json['oreAssegnate'] as num).toInt(),
  moduloOreTotali: (json['moduloOreTotali'] as num).toInt(),
  docenteId: (json['docenteId'] as num).toInt(),
  docenteNome: json['docenteNome'] as String,
  docenteCognome: json['docenteCognome'] as String,
  moduloId: (json['moduloId'] as num).toInt(),
  moduloNome: json['moduloNome'] as String,
  edizioneId: (json['edizioneId'] as num).toInt(),
  edizioneNome: json['edizioneNome'] as String,
);

Map<String, dynamic> _$$DocenteModuloResponseImplToJson(
  _$DocenteModuloResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'oreAssegnate': instance.oreAssegnate,
  'moduloOreTotali': instance.moduloOreTotali,
  'docenteId': instance.docenteId,
  'docenteNome': instance.docenteNome,
  'docenteCognome': instance.docenteCognome,
  'moduloId': instance.moduloId,
  'moduloNome': instance.moduloNome,
  'edizioneId': instance.edizioneId,
  'edizioneNome': instance.edizioneNome,
};
