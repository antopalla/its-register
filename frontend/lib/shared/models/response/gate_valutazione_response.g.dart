// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'gate_valutazione_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$GateValutazioneResponseImpl _$$GateValutazioneResponseImplFromJson(
  Map<String, dynamic> json,
) => _$GateValutazioneResponseImpl(
  sbloccata: json['sbloccata'] as bool,
  oreCompletate: (json['oreCompletate'] as num).toInt(),
  oreRichieste: (json['oreRichieste'] as num).toInt(),
);

Map<String, dynamic> _$$GateValutazioneResponseImplToJson(
  _$GateValutazioneResponseImpl instance,
) => <String, dynamic>{
  'sbloccata': instance.sbloccata,
  'oreCompletate': instance.oreCompletate,
  'oreRichieste': instance.oreRichieste,
};
