import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/features/calendario/domain/lezioni_provider.dart';
import 'package:frontend/features/circolari/domain/circolari_provider.dart';
import 'package:frontend/shared/models/response/circolare_response.dart';
import 'package:frontend/shared/models/response/lezione_response.dart';
import 'package:frontend/shared/viewmodels/base_viewmodel.dart';

/// Stato aggregato della dashboard Docente.
class DocenteDashboardState {
  final List<LezioneResponse> lezioniFuture;
  final List<LezioneResponse> lezioniPassate;
  final List<CircolareResponse> circolariRecenti;

  const DocenteDashboardState({
    required this.lezioniFuture,
    required this.lezioniPassate,
    required this.circolariRecenti,
  });
}

/// ViewModel dashboard Docente: estende BaseViewModel (ereditarietà OOP).
class DocenteViewModel extends BaseViewModel<DocenteDashboardState> {
  /// Aggrega lezioni e circolari recenti per la dashboard docente.
  @override
  Future<DocenteDashboardState> build() async {
    final lezioni = await ref.watch(lezioniProvider.future);
    final circolari = await ref.watch(circolariProvider.future);
    final oggi = _normalizeDate(DateTime.now());
    final inizioFinestraPassata = oggi.subtract(const Duration(days: 7));
    final fineFinestraFutura = oggi.add(const Duration(days: 7));

    final lezioniFuture = lezioni.where((lezione) {
      final dataLezione = _parseDate(lezione.data);
      return !dataLezione.isBefore(oggi) &&
          !dataLezione.isAfter(fineFinestraFutura);
    }).toList()..sort(_compareLezioniChronological);

    final lezioniPassate = lezioni.where((lezione) {
      final dataLezione = _parseDate(lezione.data);
      return dataLezione.isBefore(oggi) &&
          !dataLezione.isBefore(inizioFinestraPassata);
    }).toList()..sort(_compareLezioniChronological);

    final circolariRecenti = [...circolari]
      ..sort((a, b) => b.dataPubblicazione.compareTo(a.dataPubblicazione));

    return DocenteDashboardState(
      lezioniFuture: lezioniFuture,
      lezioniPassate: lezioniPassate,
      circolariRecenti: circolariRecenti.take(3).toList(),
    );
  }

  DateTime _parseDate(String value) => _normalizeDate(DateTime.parse(value));

  DateTime _normalizeDate(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  int _compareLezioniChronological(LezioneResponse a, LezioneResponse b) {
    final dataCmp = a.data.compareTo(b.data);
    if (dataCmp != 0) {
      return dataCmp;
    }

    final oraCmp = a.orarioInizio.hour.compareTo(b.orarioInizio.hour);
    if (oraCmp != 0) {
      return oraCmp;
    }

    return a.orarioInizio.minute.compareTo(b.orarioInizio.minute);
  }
}

/// Provider per la dashboard docente.
final docenteViewModelProvider =
    AsyncNotifierProvider<DocenteViewModel, DocenteDashboardState>(
      DocenteViewModel.new,
    );
