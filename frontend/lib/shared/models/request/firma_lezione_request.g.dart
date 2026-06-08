// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'firma_lezione_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$FirmaLezioneRequestImpl _$$FirmaLezioneRequestImplFromJson(
  Map<String, dynamic> json,
) => _$FirmaLezioneRequestImpl(
  assenze: (json['assenze'] as List<dynamic>)
      .map((e) => AssenzaRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$$FirmaLezioneRequestImplToJson(
  _$FirmaLezioneRequestImpl instance,
) => <String, dynamic>{'assenze': instance.assenze};
