// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$MessageRequestImpl _$$MessageRequestImplFromJson(Map<String, dynamic> json) =>
    _$MessageRequestImpl(
      conversazioneId: (json['conversazioneId'] as num).toInt(),
      testo: json['testo'] as String,
    );

Map<String, dynamic> _$$MessageRequestImplToJson(
  _$MessageRequestImpl instance,
) => <String, dynamic>{
  'conversazioneId': instance.conversazioneId,
  'testo': instance.testo,
};
