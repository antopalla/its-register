// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'docente_modulo_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocenteModuloRequestImpl _$$DocenteModuloRequestImplFromJson(
  Map<String, dynamic> json,
) => _$DocenteModuloRequestImpl(
  docenteId: (json['docenteId'] as num).toInt(),
  moduloId: (json['moduloId'] as num).toInt(),
  oreAssegnate: (json['oreAssegnate'] as num).toInt(),
);

Map<String, dynamic> _$$DocenteModuloRequestImplToJson(
  _$DocenteModuloRequestImpl instance,
) => <String, dynamic>{
  'docenteId': instance.docenteId,
  'moduloId': instance.moduloId,
  'oreAssegnate': instance.oreAssegnate,
};
