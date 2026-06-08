// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voto_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$VotoResponseImpl _$$VotoResponseImplFromJson(Map<String, dynamic> json) =>
    _$VotoResponseImpl(
      id: (json['id'] as num).toInt(),
      valore: (json['valore'] as num).toDouble(),
      tipo: json['tipo'] as String,
      data: json['data'] as String,
      note: json['note'] as String?,
      studenteId: (json['studenteId'] as num).toInt(),
      studenteNome: json['studenteNome'] as String,
      studenteCognome: json['studenteCognome'] as String,
      moduloId: (json['moduloId'] as num).toInt(),
      moduloNome: json['moduloNome'] as String,
    );

Map<String, dynamic> _$$VotoResponseImplToJson(_$VotoResponseImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'valore': instance.valore,
      'tipo': instance.tipo,
      'data': instance.data,
      'note': instance.note,
      'studenteId': instance.studenteId,
      'studenteNome': instance.studenteNome,
      'studenteCognome': instance.studenteCognome,
      'moduloId': instance.moduloId,
      'moduloNome': instance.moduloNome,
    };
