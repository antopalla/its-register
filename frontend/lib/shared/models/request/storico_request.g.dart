// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storico_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoricoRequestImpl _$$StoricoRequestImplFromJson(Map<String, dynamic> json) =>
    _$StoricoRequestImpl(
      conversazioneId: (json['conversazioneId'] as num).toInt(),
      ultimoMessaggioId: (json['ultimoMessaggioId'] as num).toInt(),
    );

Map<String, dynamic> _$$StoricoRequestImplToJson(
  _$StoricoRequestImpl instance,
) => <String, dynamic>{
  'conversazioneId': instance.conversazioneId,
  'ultimoMessaggioId': instance.ultimoMessaggioId,
};
