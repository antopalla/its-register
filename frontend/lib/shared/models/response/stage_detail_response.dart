/// DTO dettaglio stage dedicato al Tutor Aziendale.
class StageDetailResponse {
  const StageDetailResponse({
    required this.id,
    required this.dataInizio,
    required this.stato,
    required this.studenteId,
    required this.studenteNome,
    required this.studenteCognome,
    required this.aziendaId,
    required this.aziendaNome,
    required this.diariDaValidare,
    required this.presenzeDaFirmare,
    this.dataFine,
    this.oreTotali,
    this.tutorAziendaleId,
    this.tutorAziendaleNome,
    this.ultimaAttivita,
  });

  final int id;
  final String dataInizio;
  final String? dataFine;
  final int? oreTotali;
  final String stato;
  final int studenteId;
  final String studenteNome;
  final String studenteCognome;
  final int aziendaId;
  final String aziendaNome;
  final int? tutorAziendaleId;
  final String? tutorAziendaleNome;
  final int diariDaValidare;
  final int presenzeDaFirmare;
  final String? ultimaAttivita;

  factory StageDetailResponse.fromJson(Map<String, dynamic> json) {
    return StageDetailResponse(
      id: (json['id'] as num?)?.toInt() ?? 0,
      dataInizio: json['dataInizio'] as String? ?? '',
      dataFine: json['dataFine'] as String?,
      oreTotali: (json['oreTotali'] as num?)?.toInt(),
      stato: json['stato'] as String? ?? '',
      studenteId: (json['studenteId'] as num?)?.toInt() ?? 0,
      studenteNome: json['studenteNome'] as String? ?? '',
      studenteCognome: json['studenteCognome'] as String? ?? '',
      aziendaId: (json['aziendaId'] as num?)?.toInt() ?? 0,
      aziendaNome: json['aziendaNome'] as String? ?? '',
      tutorAziendaleId: (json['tutorAziendaleId'] as num?)?.toInt(),
      tutorAziendaleNome: json['tutorAziendaleNome'] as String?,
      diariDaValidare: (json['diariDaValidare'] as num?)?.toInt() ?? 0,
      presenzeDaFirmare: (json['presenzeDaFirmare'] as num?)?.toInt() ?? 0,
      ultimaAttivita: json['ultimaAttivita'] as String?,
    );
  }
}
