// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'valutazione_aula_preview_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StudenteValutazioneRowImpl _$$StudenteValutazioneRowImplFromJson(
  Map<String, dynamic> json,
) => _$StudenteValutazioneRowImpl(
  studenteId: (json['studenteId'] as num).toInt(),
  nome: json['nome'] as String,
  cognome: json['cognome'] as String,
  votoInItinere: (json['votoInItinere'] as num?)?.toDouble(),
  votoFinale: (json['votoFinale'] as num?)?.toDouble(),
  percentualePresenze: (json['percentualePresenze'] as num).toDouble(),
);

Map<String, dynamic> _$$StudenteValutazioneRowImplToJson(
  _$StudenteValutazioneRowImpl instance,
) => <String, dynamic>{
  'studenteId': instance.studenteId,
  'nome': instance.nome,
  'cognome': instance.cognome,
  'votoInItinere': instance.votoInItinere,
  'votoFinale': instance.votoFinale,
  'percentualePresenze': instance.percentualePresenze,
};

_$RiepilogoAulaImpl _$$RiepilogoAulaImplFromJson(Map<String, dynamic> json) =>
    _$RiepilogoAulaImpl(
      mediaVotoFinale: (json['mediaVotoFinale'] as num?)?.toDouble(),
      mediaPresenze: (json['mediaPresenze'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$RiepilogoAulaImplToJson(_$RiepilogoAulaImpl instance) =>
    <String, dynamic>{
      'mediaVotoFinale': instance.mediaVotoFinale,
      'mediaPresenze': instance.mediaPresenze,
    };

_$ValutazioneAulaPreviewResponseImpl
_$$ValutazioneAulaPreviewResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ValutazioneAulaPreviewResponseImpl(
  rows: (json['rows'] as List<dynamic>)
      .map((e) => StudenteValutazioneRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  riepilogo: RiepilogoAula.fromJson(json['riepilogo'] as Map<String, dynamic>),
);

Map<String, dynamic> _$$ValutazioneAulaPreviewResponseImplToJson(
  _$ValutazioneAulaPreviewResponseImpl instance,
) => <String, dynamic>{'rows': instance.rows, 'riepilogo': instance.riepilogo};
