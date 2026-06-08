// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'assenza_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$AssenzaRequestImpl _$$AssenzaRequestImplFromJson(Map<String, dynamic> json) =>
    _$AssenzaRequestImpl(
      studenteId: (json['studenteId'] as num).toInt(),
      tipo: $enumDecode(_$TipoAssenzaEnumMap, json['tipo']),
      orarioInizio: const NullableLocalTimeConverter().fromJson(
        json['orarioInizio'] as String?,
      ),
      orarioFine: const NullableLocalTimeConverter().fromJson(
        json['orarioFine'] as String?,
      ),
      note: json['note'] as String?,
    );

Map<String, dynamic> _$$AssenzaRequestImplToJson(
  _$AssenzaRequestImpl instance,
) => <String, dynamic>{
  'studenteId': instance.studenteId,
  'tipo': _$TipoAssenzaEnumMap[instance.tipo]!,
  'orarioInizio': const NullableLocalTimeConverter().toJson(
    instance.orarioInizio,
  ),
  'orarioFine': const NullableLocalTimeConverter().toJson(instance.orarioFine),
  'note': instance.note,
};

const _$TipoAssenzaEnumMap = {
  TipoAssenza.assenza: 'ASSENZA',
  TipoAssenza.ritardo: 'RITARDO',
  TipoAssenza.uscitaAnt: 'USCITA_ANT',
};
