// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utente_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UtenteResponseImpl _$$UtenteResponseImplFromJson(Map<String, dynamic> json) =>
    _$UtenteResponseImpl(
      id: (json['id'] as num).toInt(),
      username: json['username'] as String,
      email: json['email'] as String,
      nome: json['nome'] as String,
      cognome: json['cognome'] as String,
      ruolo: json['ruolo'] as String,
      attivo: json['attivo'] as bool,
      passwordDaModificare: json['passwordDaModificare'] as bool,
      dataCreazione: json['dataCreazione'] as String,
      cf: json['cf'] as String?,
      telefono: json['telefono'] as String?,
      dataNascita: json['dataNascita'] as String?,
      annoCorso: (json['annoCorso'] as num?)?.toInt(),
      specializzazione: json['specializzazione'] as String?,
      aziendaId: (json['aziendaId'] as num?)?.toInt(),
      aziendaNome: json['aziendaNome'] as String?,
      downloadUrl: json['downloadUrl'] as String?,
      oreAssenza: (json['oreAssenza'] as num?)?.toDouble(),
    );

Map<String, dynamic> _$$UtenteResponseImplToJson(
  _$UtenteResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'email': instance.email,
  'nome': instance.nome,
  'cognome': instance.cognome,
  'ruolo': instance.ruolo,
  'attivo': instance.attivo,
  'passwordDaModificare': instance.passwordDaModificare,
  'dataCreazione': instance.dataCreazione,
  'cf': instance.cf,
  'telefono': instance.telefono,
  'dataNascita': instance.dataNascita,
  'annoCorso': instance.annoCorso,
  'specializzazione': instance.specializzazione,
  'aziendaId': instance.aziendaId,
  'aziendaNome': instance.aziendaNome,
  'downloadUrl': instance.downloadUrl,
  'oreAssenza': instance.oreAssenza,
};
