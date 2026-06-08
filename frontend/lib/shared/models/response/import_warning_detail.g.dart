// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_warning_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ImportWarningDetailImpl _$$ImportWarningDetailImplFromJson(
  Map<String, dynamic> json,
) => _$ImportWarningDetailImpl(
  riga: (json['riga'] as num).toInt(),
  ruoloRilevato: json['ruoloRilevato'] as String,
  messaggio: json['messaggio'] as String,
);

Map<String, dynamic> _$$ImportWarningDetailImplToJson(
  _$ImportWarningDetailImpl instance,
) => <String, dynamic>{
  'riga': instance.riga,
  'ruoloRilevato': instance.ruoloRilevato,
  'messaggio': instance.messaggio,
};
