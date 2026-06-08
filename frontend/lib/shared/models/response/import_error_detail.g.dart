// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_error_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ImportErrorDetailImpl _$$ImportErrorDetailImplFromJson(
  Map<String, dynamic> json,
) => _$ImportErrorDetailImpl(
  riga: (json['riga'] as num).toInt(),
  campo: json['campo'] as String,
  messaggio: json['messaggio'] as String,
);

Map<String, dynamic> _$$ImportErrorDetailImplToJson(
  _$ImportErrorDetailImpl instance,
) => <String, dynamic>{
  'riga': instance.riga,
  'campo': instance.campo,
  'messaggio': instance.messaggio,
};
