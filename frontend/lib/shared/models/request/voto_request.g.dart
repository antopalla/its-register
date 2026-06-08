// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voto_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VotoRequestImpl _$$VotoRequestImplFromJson(Map<String, dynamic> json) =>
    _$VotoRequestImpl(
      studenteId: (json['studenteId'] as num).toInt(),
      moduloId: (json['moduloId'] as num).toInt(),
      valore: (json['valore'] as num).toDouble(),
      tipo: $enumDecode(_$TipoVotoEnumMap, json['tipo']),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$VotoRequestImplToJson(_$VotoRequestImpl instance) =>
    <String, dynamic>{
      'studenteId': instance.studenteId,
      'moduloId': instance.moduloId,
      'valore': instance.valore,
      'tipo': _$TipoVotoEnumMap[instance.tipo]!,
      'note': instance.note,
    };

const _$TipoVotoEnumMap = {
  TipoVoto.inItinere: 'IN_ITINERE',
  TipoVoto.finale: 'FINALE',
};
