// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'storico_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$StoricoResponseImpl _$$StoricoResponseImplFromJson(
  Map<String, dynamic> json,
) => _$StoricoResponseImpl(
  messaggi: (json['messaggi'] as List<dynamic>)
      .map((e) => MessageResponse.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$StoricoResponseImplToJson(
  _$StoricoResponseImpl instance,
) => <String, dynamic>{'messaggi': instance.messaggi};
