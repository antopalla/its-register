/// DTO risposta per i contatori backend della dashboard Tutor Aziendale.
class TutorAzDashboardResponse {
  const TutorAzDashboardResponse({
    required this.presenzeDaFirmare,
    required this.diariDaValidare,
  });

  final int presenzeDaFirmare;
  final int diariDaValidare;

  factory TutorAzDashboardResponse.fromJson(Map<String, dynamic> json) {
    return TutorAzDashboardResponse(
      presenzeDaFirmare: (json['presenzeDaFirmare'] as num?)?.toInt() ?? 0,
      diariDaValidare: (json['diariDaValidare'] as num?)?.toInt() ?? 0,
    );
  }
}
