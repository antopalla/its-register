// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'azienda_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AziendaRequestImpl _$$AziendaRequestImplFromJson(Map<String, dynamic> json) =>
    _$AziendaRequestImpl(
      ragioneSociale: json['ragioneSociale'] as String,
      sedeLegale: json['sedeLegale'] as String?,
      referente: json['referente'] as String?,
      telefono: json['telefono'] as String?,
      email: json['email'] as String?,
      piva: json['piva'] as String?,
    );

Map<String, dynamic> _$$AziendaRequestImplToJson(
  _$AziendaRequestImpl instance,
) => <String, dynamic>{
  'ragioneSociale': instance.ragioneSociale,
  'sedeLegale': instance.sedeLegale,
  'referente': instance.referente,
  'telefono': instance.telefono,
  'email': instance.email,
  'piva': instance.piva,
};
