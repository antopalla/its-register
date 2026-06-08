// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'docente_con_totale_ore_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocenteConTotaleOreResponseImpl _$$DocenteConTotaleOreResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DocenteConTotaleOreResponseImpl(
  docenteId: (json['docenteId'] as num).toInt(),
  nome: json['nome'] as String,
  cognome: json['cognome'] as String,
  email: json['email'] as String,
  totaleOre: (json['totaleOre'] as num).toInt(),
);

Map<String, dynamic> _$$DocenteConTotaleOreResponseImplToJson(
  _$DocenteConTotaleOreResponseImpl instance,
) => <String, dynamic>{
  'docenteId': instance.docenteId,
  'nome': instance.nome,
  'cognome': instance.cognome,
  'email': instance.email,
  'totaleOre': instance.totaleOre,
};
