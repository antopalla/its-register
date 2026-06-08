// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'documento_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$DocumentoResponseImpl _$$DocumentoResponseImplFromJson(
  Map<String, dynamic> json,
) => _$DocumentoResponseImpl(
  id: (json['id'] as num).toInt(),
  nome: json['nome'] as String,
  mimeType: json['mimeType'] as String,
  dimensione: (json['dimensione'] as num).toInt(),
  stato: json['stato'] as String,
  lezioneId: (json['lezioneId'] as num?)?.toInt(),
  moduloId: (json['moduloId'] as num?)?.toInt(),
);

Map<String, dynamic> _$$DocumentoResponseImplToJson(
  _$DocumentoResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'nome': instance.nome,
  'mimeType': instance.mimeType,
  'dimensione': instance.dimensione,
  'stato': instance.stato,
  'lezioneId': instance.lezioneId,
  'moduloId': instance.moduloId,
};
