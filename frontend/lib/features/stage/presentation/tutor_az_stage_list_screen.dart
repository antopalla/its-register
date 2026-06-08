import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:shadcn_ui/shadcn_ui.dart';
import 'package:frontend/core/router/route_constants.dart';
import 'package:frontend/features/stage/domain/stage_provider.dart';
import 'package:frontend/shared/models/response/stage_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/stage_progress_card.dart';
import 'package:frontend/shared/widgets/web_content_area.dart';

/// Root screen stage per il Tutor Aziendale con filtri e accesso al dettaglio.
class TutorAzStageListScreen extends ConsumerStatefulWidget {
  const TutorAzStageListScreen({super.key});

  @override
  ConsumerState<TutorAzStageListScreen> createState() =>
      _TutorAzStageListScreenState();
}

class _TutorAzStageListScreenState
    extends ConsumerState<TutorAzStageListScreen> {
  final _searchCtrl = TextEditingController();
  DateTime? _fromDate;
  DateTime? _toDate;

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final stageAsync = ref.watch(stageListProvider);

    return WebContentArea(
      child: stageAsync.when(
        data: (stages) {
          final filtered = _filterStages(stages);
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Stage attivi',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const SizedBox(height: 20),
                ShadCard(
                  padding: const EdgeInsets.all(16),
                  child: Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    crossAxisAlignment: WrapCrossAlignment.end,
                    children: [
                      SizedBox(
                        width: 280,
                        child: ShadInput(
                          controller: _searchCtrl,
                          placeholder: const Text('Cerca per nome studente'),
                          onChanged: (_) => setState(() {}),
                        ),
                      ),
                      _DateFilterButton(
                        label: 'Da',
                        value: _fromDate,
                        onPressed: () => _pickDate(isFrom: true),
                      ),
                      _DateFilterButton(
                        label: 'A',
                        value: _toDate,
                        onPressed: () => _pickDate(isFrom: false),
                      ),
                      ShadButton.outline(
                        onPressed: _clearFilters,
                        child: const Text('Reset filtri'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                if (filtered.isEmpty)
                  const ShadCard(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Nessuno stage corrisponde ai filtri selezionati.',
                      ),
                    ),
                  )
                else
                  ...filtered.map(
                    (stage) => StageProgressCard(
                      stage: stage,
                      oreSvolte: stage.oreEffettuate ?? 0,
                      onTap: () => context.push(
                        RouteConstants.tutorAzStageDetail(stage.id),
                      ),
                    ),
                  ),
                const SizedBox(height: 28),
                Text(
                  'Stage archiviati',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10),
                ..._filterArchivedStages(stages).map(
                  (stage) => StageProgressCard(
                    stage: stage,
                    oreSvolte: stage.oreEffettuate ?? 0,
                    onTap: () => context.push(
                      RouteConstants.tutorAzStageDetail(stage.id),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              AppSnackbar.messageFor(e),
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ),
        ),
      ),
    );
  }

  List<StageResponse> _filterStages(List<StageResponse> stages) {
    final query = _searchCtrl.text.trim().toLowerCase();
    return stages.where((stage) {
      if (stage.stato.toUpperCase() != 'ATTIVO') {
        return false;
      }

      final fullName = '${stage.studenteNome} ${stage.studenteCognome}'
          .toLowerCase();
      if (query.isNotEmpty && !fullName.contains(query)) {
        return false;
      }

      final start = DateTime.tryParse(stage.dataInizio);
      final end = stage.dataFine == null
          ? null
          : DateTime.tryParse(stage.dataFine!);
      if (_fromDate != null && end != null && end.isBefore(_fromDate!)) {
        return false;
      }
      if (_toDate != null && start != null && start.isAfter(_toDate!)) {
        return false;
      }
      return true;
    }).toList();
  }

  List<StageResponse> _filterArchivedStages(List<StageResponse> stages) {
    final query = _searchCtrl.text.trim().toLowerCase();
    return stages.where((stage) {
      if (stage.stato.toUpperCase() == 'ATTIVO') {
        return false;
      }

      final fullName = '${stage.studenteNome} ${stage.studenteCognome}'
          .toLowerCase();
      if (query.isNotEmpty && !fullName.contains(query)) {
        return false;
      }

      final start = DateTime.tryParse(stage.dataInizio);
      final end = stage.dataFine == null
          ? null
          : DateTime.tryParse(stage.dataFine!);
      if (_fromDate != null && end != null && end.isBefore(_fromDate!)) {
        return false;
      }
      if (_toDate != null && start != null && start.isAfter(_toDate!)) {
        return false;
      }
      return true;
    }).toList();
  }

  Future<void> _pickDate({required bool isFrom}) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: isFrom
          ? (_fromDate ?? DateTime.now())
          : (_toDate ?? DateTime.now()),
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (isFrom) {
        _fromDate = picked;
      } else {
        _toDate = picked;
      }
    });
  }

  void _clearFilters() {
    setState(() {
      _searchCtrl.clear();
      _fromDate = null;
      _toDate = null;
    });
  }
}

class _DateFilterButton extends StatelessWidget {
  const _DateFilterButton({
    required this.label,
    required this.value,
    required this.onPressed,
  });

  final String label;
  final DateTime? value;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return ShadButton.outline(
      onPressed: onPressed,
      child: Text(
        value == null
            ? '$label: seleziona'
            : '$label: ${value!.day.toString().padLeft(2, '0')}/${value!.month.toString().padLeft(2, '0')}/${value!.year}',
      ),
    );
  }
}
