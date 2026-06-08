// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'azienda_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AziendaResponseImpl _$$AziendaResponseImplFromJson(
  Map<String, dynamic> json,
) => _$AziendaResponseImpl(
  id: (json['id'] as num).toInt(),
  ragioneSociale: json['ragioneSociale'] as String,
  sedeLegale: json['sedeLegale'] as String?,
  referente: json['referente'] as String?,
  telefono: json['telefono'] as String?,
  email: json['email'] as String?,
  piva: json['piva'] as String?,
);

Map<String, dynamic> _$$AziendaResponseImplToJson(
  _$AziendaResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'ragioneSociale': instance.ragioneSociale,
  'sedeLegale': instance.sedeLegale,
  'referente': instance.referente,
  'telefono': instance.telefono,
  'email': instance.email,
  'piva': instance.piva,
};
