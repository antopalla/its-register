// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_job_status_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$ExportJobStatusResponseImpl _$$ExportJobStatusResponseImplFromJson(
  Map<String, dynamic> json,
) => _$ExportJobStatusResponseImpl(
  jobId: json['jobId'] as String,
  stato: json['stato'] as String,
  errore: json['errore'] as String?,
  dataCompletamento: json['dataCompletamento'] as String?,
);

Map<String, dynamic> _$$ExportJobStatusResponseImplToJson(
  _$ExportJobStatusResponseImpl instance,
) => <String, dynamic>{
  'jobId': instance.jobId,
  'stato': instance.stato,
  'errore': instance.errore,
  'dataCompletamento': instance.dataCompletamento,
};
