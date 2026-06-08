// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aggiorna_stato_iscrizione_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AggiornaStatoIscrizioneRequestImpl
_$$AggiornaStatoIscrizioneRequestImplFromJson(Map<String, dynamic> json) =>
    _$AggiornaStatoIscrizioneRequestImpl(
      stato: $enumDecode(_$StatoIscrizioneEnumMap, json['stato']),
      motivoFine: json['motivoFine'] as String?,
    );

Map<String, dynamic> _$$AggiornaStatoIscrizioneRequestImplToJson(
  _$AggiornaStatoIscrizioneRequestImpl instance,
) => <String, dynamic>{
  'stato': _$StatoIscrizioneEnumMap[instance.stato]!,
  'motivoFine': instance.motivoFine,
};

const _$StatoIscrizioneEnumMap = {
  StatoIscrizione.attiva: 'ATTIVA',
  StatoIscrizione.ritirato: 'RITIRATO',
  StatoIscrizione.trasferito: 'TRASFERITO',
  StatoIscrizione.completato: 'COMPLETATO',
};
