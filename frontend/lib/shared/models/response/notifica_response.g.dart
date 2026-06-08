// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notifica_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NotificaResponseImpl _$$NotificaResponseImplFromJson(
  Map<String, dynamic> json,
) => _$NotificaResponseImpl(
  id: (json['id'] as num).toInt(),
  tipo: json['tipo'] as String,
  titolo: json['titolo'] as String,
  corpo: json['corpo'] as String,
  priorita: json['priorita'] as String,
  linkRiferimento: json['linkRiferimento'] as String?,
  letto: json['letto'] as bool,
  dataCreazione: json['dataCreazione'] as String,
);

Map<String, dynamic> _$$NotificaResponseImplToJson(
  _$NotificaResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'tipo': instance.tipo,
  'titolo': instance.titolo,
  'corpo': instance.corpo,
  'priorita': instance.priorita,
  'linkRiferimento': instance.linkRiferimento,
  'letto': instance.letto,
  'dataCreazione': instance.dataCreazione,
};
