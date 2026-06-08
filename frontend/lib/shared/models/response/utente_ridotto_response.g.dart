// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'utente_ridotto_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$UtenteRidottoResponseImpl _$$UtenteRidottoResponseImplFromJson(
  Map<String, dynamic> json,
) => _$UtenteRidottoResponseImpl(
  id: (json['id'] as num).toInt(),
  username: json['username'] as String,
  nome: json['nome'] as String,
  cognome: json['cognome'] as String,
  ruolo: json['ruolo'] as String,
);

Map<String, dynamic> _$$UtenteRidottoResponseImplToJson(
  _$UtenteRidottoResponseImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'username': instance.username,
  'nome': instance.nome,
  'cognome': instance.cognome,
  'ruolo': instance.ruolo,
};
