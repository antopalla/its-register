// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'modulo_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ModuloRequestImpl _$$ModuloRequestImplFromJson(Map<String, dynamic> json) =>
    _$ModuloRequestImpl(
      nome: json['nome'] as String,
      oreTotali: (json['oreTotali'] as num).toInt(),
      descrizione: json['descrizione'] as String?,
    );

Map<String, dynamic> _$$ModuloRequestImplToJson(_$ModuloRequestImpl instance) =>
    <String, dynamic>{
      'nome': instance.nome,
      'oreTotali': instance.oreTotali,
      'descrizione': instance.descrizione,
    };
