/// DTO tutor-specifico per la consultazione del diario di bordo.
class TutorAzDiarioEntryResponse {
  const TutorAzDiarioEntryResponse({
    required this.id,
    required this.stageId,
    required this.data,
    required this.stato,
    required this.contenuto,
    this.osservazioni,
  });

  final int id;
  final int stageId;
  final String data;
  final String stato;
  final String contenuto;
  final String? osservazioni;

  factory TutorAzDiarioEntryResponse.fromJson(Map<String, dynamic> json) {
    return TutorAzDiarioEntryResponse(
      id: (json['id'] as num?)?.toInt() ?? 0,
      stageId: (json['stageId'] as num?)?.toInt() ?? 0,
      data: json['data'] as String? ?? '',
      stato: json['stato'] as String? ?? '',
      contenuto: json['contenuto'] as String? ?? '',
      osservazioni: json['osservazioni'] as String?,
    );
  }
}
