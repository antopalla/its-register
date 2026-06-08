// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cambio_password_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$CambioPasswordRequestImpl _$$CambioPasswordRequestImplFromJson(
  Map<String, dynamic> json,
) => _$CambioPasswordRequestImpl(
  passwordAttuale: json['passwordAttuale'] as String,
  nuovaPassword: json['nuovaPassword'] as String,
  confermaPassword: json['confermaPassword'] as String,
);

Map<String, dynamic> _$$CambioPasswordRequestImplToJson(
  _$CambioPasswordRequestImpl instance,
) => <String, dynamic>{
  'passwordAttuale': instance.passwordAttuale,
  'nuovaPassword': instance.nuovaPassword,
  'confermaPassword': instance.confermaPassword,
};
