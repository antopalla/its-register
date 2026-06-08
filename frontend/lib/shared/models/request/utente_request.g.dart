// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utente_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UtenteRequestImpl _$$UtenteRequestImplFromJson(Map<String, dynamic> json) =>
    _$UtenteRequestImpl(
      nome: json['nome'] as String,
      cognome: json['cognome'] as String,
      email: json['email'] as String,
      ruolo: $enumDecode(_$RuoloEnumMap, json['ruolo']),
      cf: json['cf'] as String?,
      telefono: json['telefono'] as String?,
      dataNascita: json['dataNascita'] as String?,
      annoCorso: (json['annoCorso'] as num?)?.toInt(),
      specializzazione: json['specializzazione'] as String?,
      aziendaId: (json['aziendaId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$UtenteRequestImplToJson(_$UtenteRequestImpl instance) =>
    <String, dynamic>{
      'nome': instance.nome,
      'cognome': instance.cognome,
      'email': instance.email,
      'ruolo': _$RuoloEnumMap[instance.ruolo]!,
      'cf': instance.cf,
      'telefono': instance.telefono,
      'dataNascita': instance.dataNascita,
      'annoCorso': instance.annoCorso,
      'specializzazione': instance.specializzazione,
      'aziendaId': instance.aziendaId,
    };

const _$RuoloEnumMap = {
  Ruolo.admin: 'ADMIN',
  Ruolo.tutor: 'TUTOR',
  Ruolo.tutorAz: 'TUTOR_AZ',
  Ruolo.docente: 'DOCENTE',
  Ruolo.studente: 'STUDENTE',
};
