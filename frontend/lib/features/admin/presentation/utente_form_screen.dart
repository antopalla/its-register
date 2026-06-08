import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:frontend/core/utils/web_download.dart';
import 'package:frontend/features/admin/domain/admin_repository_providers.dart';
import 'package:frontend/features/admin/domain/aziende_provider.dart';
import 'package:frontend/features/admin/domain/utenti_provider.dart';
import 'package:frontend/shared/models/enums/ruolo.dart';
import 'package:frontend/shared/models/request/utente_request.dart';
import 'package:frontend/shared/models/response/utente_response.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:frontend/shared/widgets/credenziali_bottom_sheet.dart';
import 'package:frontend/shared/widgets/date_time_picker_field.dart';

/// Form creazione / modifica utente per ROLE_ADMIN.
///
/// Campi dinamici per ruolo:
/// - Studente: annoCorso, CF
/// - Docente: specializzazione
/// - TutorAz: aziendaId
///
/// In creazione, dopo il successo mostra [CredenzialiBottomSheet].
class UtenteFormScreen extends ConsumerStatefulWidget {
  const UtenteFormScreen({super.key, this.utenteId});

  /// Null = creazione, non null = modifica.
  final int? utenteId;

  @override
  ConsumerState<UtenteFormScreen> createState() => _UtenteFormScreenState();
}

class _UtenteFormScreenState extends ConsumerState<UtenteFormScreen>
    with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _nomeCtrl = TextEditingController();
  final _cognomeCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _cfCtrl = TextEditingController();
  final _telefonoCtrl = TextEditingController();
  final _specializzazioneCtrl = TextEditingController();
  Ruolo _ruolo = Ruolo.studente;
  int? _annoCorso;
  int? _aziendaId;
  DateTime? _dataNascita;
  bool _loading = false;

  bool get _isModifica => widget.utenteId != null;

  @override
  void initState() {
    super.initState();
    if (_isModifica) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _precompila());
    }
  }

  void _precompila() {
    final utenti = ref.read(utentiProvider).valueOrNull ?? [];
    final utente = utenti.where((u) => u.id == widget.utenteId).firstOrNull;
    if (utente != null) _popolaDaUtente(utente);
  }

  void _popolaDaUtente(UtenteResponse u) {
    _nomeCtrl.text = u.nome;
    _cognomeCtrl.text = u.cognome;
    _emailCtrl.text = u.email;
    _cfCtrl.text = u.cf ?? '';
    _telefonoCtrl.text = u.telefono ?? '';
    _specializzazioneCtrl.text = u.specializzazione ?? '';
    // Mappa i valori JSON del backend (es. "TUTOR_AZ") verso l'enum Ruolo.
    const ruoloByBackend = {
      'ADMIN': Ruolo.admin,
      'TUTOR': Ruolo.tutor,
      'TUTOR_AZ': Ruolo.tutorAz,
      'DOCENTE': Ruolo.docente,
      'STUDENTE': Ruolo.studente,
    };
    _ruolo = ruoloByBackend[u.ruolo] ?? Ruolo.studente;
    _annoCorso = u.annoCorso;
    _aziendaId = u.aziendaId;
    _dataNascita =
        u.dataNascita != null ? DateTime.tryParse(u.dataNascita!) : null;
    setState(() {});
  }

  @override
  void dispose() {
    _nomeCtrl.dispose();
    _cognomeCtrl.dispose();
    _emailCtrl.dispose();
    _cfCtrl.dispose();
    _telefonoCtrl.dispose();
    _specializzazioneCtrl.dispose();
    super.dispose();
  }

  UtenteRequest _buildRequest() {
    return UtenteRequest(
      nome: _nomeCtrl.text.trim(),
      cognome: _cognomeCtrl.text.trim(),
      email: _emailCtrl.text.trim(),
      ruolo: _ruolo,
      cf: _cfCtrl.text.trim().isEmpty ? null : _cfCtrl.text.trim(),
      telefono: _telefonoCtrl.text.trim().isEmpty
          ? null
          : _telefonoCtrl.text.trim(),
      specializzazione: _specializzazioneCtrl.text.trim().isEmpty
          ? null
          : _specializzazioneCtrl.text.trim(),
      annoCorso: _annoCorso,
      aziendaId: _aziendaId,
      dataNascita: _dataNascita != null
          ? DateFormat('yyyy-MM-dd').format(_dataNascita!)
          : null,
    );
  }

  /// Valida il CF come obbligatorio per tutti i ruoli.
  /// Esegue prima la verifica required, poi il formato CF.
  String? _validateCFRequired(String? value) {
    final req = validateRequired(value, fieldName: 'Codice fiscale');
    if (req != null) return req;
    return validateCF(value);
  }

  Future<void> _salva() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    setState(() => _loading = true);

    try {
      if (_isModifica) {
        await ref
            .read(utentiProvider.notifier)
            .aggiorna(widget.utenteId!, _buildRequest());
        if (mounted) {
          AppSnackbar.showSuccess(context, 'Utente aggiornato');
          Navigator.of(context).pop();
        }
      } else {
        final credenziali =
            await ref.read(utentiProvider.notifier).crea(_buildRequest());
        if (mounted) {
          await CredenzialiBottomSheet.mostra(
            context: context,
            username: '${_nomeCtrl.text}.${_cognomeCtrl.text}'.toLowerCase(),
            ruolo: _ruolo.name.toUpperCase(),
            credenziali: credenziali,
            onDownload: () async {
              // Estrae userId dall'URL /api/users/{id}/credenziali
              final match = RegExp(r'/api/users/(\d+)/').firstMatch(credenziali.downloadUrl);
              final userId = match != null ? int.tryParse(match.group(1)!) : null;
              if (userId == null) throw Exception('URL credenziali non valido');
              final bytes = await ref.read(utenteRepositoryProvider).scaricaCredenziali(userId);
              final filename = '${_nomeCtrl.text}_${_cognomeCtrl.text}_credenziali.txt'
                  .toLowerCase()
                  .replaceAll(' ', '_');
              downloadFileBrowser(bytes, filename);
            },
          );
          if (mounted) Navigator.of(context).pop();
        }
      }
    } catch (e) {
      if (mounted) {
        AppSnackbar.showError(context, e);
      }
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final aziendeAsync = ref.watch(aziendeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(_isModifica ? 'Modifica utente' : 'Nuovo utente'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Ruolo (prima perché determina i campi dinamici)
              DropdownButtonFormField<Ruolo>(
                key: ValueKey(_ruolo),
                decoration: const InputDecoration(
                  labelText: 'Ruolo',
                  border: OutlineInputBorder(),
                ),
                initialValue: _ruolo,
                items: Ruolo.values
                    .where((r) => r != Ruolo.admin || _ruolo == Ruolo.admin)
                    .map((r) => DropdownMenuItem(
                          value: r,
                          child: Text(r.name.toUpperCase()),
                        ))
                    .toList(),
                onChanged: (v) => setState(() {
                  _ruolo = v ?? Ruolo.studente;
                  _annoCorso = null;
                  _aziendaId = null;
                }),
              ),
              const SizedBox(height: 12),
              // Nome + Cognome
              Row(
                children: [
                   Expanded(
                    child: TextFormField(
                      key: const ValueKey('utente_nome'),
                      controller: _nomeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Nome *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          validateRequired(v, fieldName: 'Nome'),
                    ),
                  ),
                  const SizedBox(width: 12),
                   Expanded(
                    child: TextFormField(
                      key: const ValueKey('utente_cognome'),
                      controller: _cognomeCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Cognome *',
                        border: OutlineInputBorder(),
                      ),
                      validator: (v) =>
                          validateRequired(v, fieldName: 'Cognome'),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('utente_email'),
                controller: _emailCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email *',
                  border: OutlineInputBorder(),
                ),
                validator: validateEmail,
              ),
              const SizedBox(height: 12),
              // Codice fiscale: obbligatorio per tutti i ruoli
              TextFormField(
                key: const ValueKey('utente_cf'),
                controller: _cfCtrl,
                textCapitalization: TextCapitalization.characters,
                decoration: const InputDecoration(
                  labelText: 'Codice fiscale *',
                  border: OutlineInputBorder(),
                ),
                validator: _validateCFRequired,
              ),
              const SizedBox(height: 12),
              TextFormField(
                key: const ValueKey('utente_telefono'),
                controller: _telefonoCtrl,
                keyboardType: TextInputType.phone,
                decoration: const InputDecoration(
                  labelText: 'Telefono',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              // Data di nascita: obbligatoria per tutti i ruoli
              FormField<DateTime>(
                validator: (_) => _dataNascita == null
                    ? 'Data di nascita è obbligatoria'
                    : null,
                builder: (field) => Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    DatePickerField(
                      label: 'Data di nascita *',
                      value: _dataNascita,
                      lastDate: DateTime.now(),
                      firstDate: DateTime(1920),
                      onChanged: (d) {
                        setState(() => _dataNascita = d);
                        field.didChange(d);
                      },
                    ),
                    if (field.hasError)
                      Padding(
                        padding: const EdgeInsets.only(left: 12, top: 4),
                        child: Text(
                          field.errorText!,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                            fontSize: 12,
                          ),
                        ),
                      ),
                  ],
                ),
              ),

              // Campi dinamici per ruolo
              if (_ruolo == Ruolo.studente) ...[
                const SizedBox(height: 12),
                DropdownButtonFormField<int>(
                  key: ValueKey(_annoCorso),
                  decoration: const InputDecoration(
                    labelText: 'Anno corso',
                    border: OutlineInputBorder(),
                  ),
                  initialValue: _annoCorso,
                  items: const [
                    DropdownMenuItem(value: 1, child: Text('Anno 1')),
                    DropdownMenuItem(value: 2, child: Text('Anno 2')),
                  ],
                  onChanged: (v) => setState(() => _annoCorso = v),
                ),
              ],
              if (_ruolo == Ruolo.docente) ...[
                const SizedBox(height: 12),
                TextFormField(
                  key: const ValueKey('utente_specializzazione'),
                  controller: _specializzazioneCtrl,
                  decoration: const InputDecoration(
                    labelText: 'Specializzazione',
                    border: OutlineInputBorder(),
                  ),
                ),
              ],
              if (_ruolo == Ruolo.tutorAz) ...[
                const SizedBox(height: 12),
                aziendeAsync.when(
                  data: (aziende) => DropdownButtonFormField<int>(
                    key: ValueKey(_aziendaId),
                    decoration: const InputDecoration(
                      labelText: 'Azienda',
                      border: OutlineInputBorder(),
                    ),
                    initialValue: _aziendaId,
                    items: aziende
                        .map((a) => DropdownMenuItem(
                              value: a.id,
                              child: Text(a.ragioneSociale),
                            ))
                        .toList(),
                    onChanged: (v) => setState(() => _aziendaId = v),
                  ),
                  loading: () => const LinearProgressIndicator(),
                  error: (_, __) =>
                      const Text('Errore caricamento aziende'),
                ),
              ],

              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _loading ? null : _salva,
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: _loading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        _isModifica ? 'Salva modifiche' : 'Crea utente',
                        style: const TextStyle(fontSize: 16),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
