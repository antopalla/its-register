// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'modulo_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ModuloResponseImpl _$$ModuloResponseImplFromJson(Map<String, dynamic> json) =>
    _$ModuloResponseImpl(
      id: (json['id'] as num).toInt(),
      nome: json['nome'] as String,
      oreTotali: (json['oreTotali'] as num).toInt(),
      descrizione: json['descrizione'] as String?,
      riutilizzabile: json['riutilizzabile'] as bool,
    );

Map<String, dynamic> _$$ModuloResponseImplToJson(
  _$ModuloResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'nome': instance.nome,
  'oreTotali': instance.oreTotali,
  'descrizione': instance.descrizione,
  'riutilizzabile': instance.riutilizzabile,
};
