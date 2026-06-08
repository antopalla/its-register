// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credenzial_download_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CredenzialDownloadResponseImpl _$$CredenzialDownloadResponseImplFromJson(
  Map<String, dynamic> json,
) => _$CredenzialDownloadResponseImpl(
  downloadUrl: json['downloadUrl'] as String,
  scadenzaOre: (json['scadenzaOre'] as num).toInt(),
);

Map<String, dynamic> _$$CredenzialDownloadResponseImplToJson(
  _$CredenzialDownloadResponseImpl instance,
) => <String, dynamic>{
  'downloadUrl': instance.downloadUrl,
  'scadenzaOre': instance.scadenzaOre,
};
