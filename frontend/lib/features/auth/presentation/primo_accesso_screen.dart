import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:frontend/core/storage/storage_provider.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/features/auth/domain/authenticated_auth_provider.dart';
import 'package:frontend/shared/models/request/primo_accesso_request.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata di primo accesso obbligatorio.
///
/// Route bloccante senza back navigation.
/// Mostra indicatori requisiti password in tempo reale.
/// Chiama [POST /api/auth/primo-accesso].
class PrimoAccessoScreen extends ConsumerStatefulWidget {
  const PrimoAccessoScreen({super.key});

  @override
  ConsumerState<PrimoAccessoScreen> createState() =>
      _PrimoAccessoScreenState();
}

class _PrimoAccessoScreenState extends ConsumerState<PrimoAccessoScreen>
    with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _nuovaPasswordController = TextEditingController();
  final _confermaPasswordController = TextEditingController();
  bool _nuovaVisibile = false;
  bool _confermaVisibile = false;
  bool _loading = false;
  String? _errorMessage;

  // Requisiti in tempo reale
  bool get _hasLength => _nuovaPasswordController.text.length >= 8;
  bool get _hasMaiuscola =>
      RegExp(r'[A-Z]').hasMatch(_nuovaPasswordController.text);
  bool get _hasNumero =>
      RegExp(r'[0-9]').hasMatch(_nuovaPasswordController.text);
  bool get _hasSpeciale =>
      RegExp(r'[!@#\$%^&*(),.?":{}|<>_\-]')
          .hasMatch(_nuovaPasswordController.text);

  bool get _tuttiRequisiti =>
      _hasLength && _hasMaiuscola && _hasNumero && _hasSpeciale;

  @override
  void initState() {
    super.initState();
    _nuovaPasswordController.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _nuovaPasswordController.dispose();
    _confermaPasswordController.dispose();
    super.dispose();
  }

  Future<void> _conferma() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    if (!_tuttiRequisiti) return;

    setState(() {
      _loading = true;
      _errorMessage = null;
    });

    try {
      await ref.read(authenticatedAuthRepositoryProvider).primoAccesso(
            PrimoAccessoRequest(
              nuovaPassword: _nuovaPasswordController.text,
              confermaPassword: _confermaPasswordController.text,
            ),
          );
      // Aggiorna lo storage locale e lo stato auth; GoRouter ridirigerà alla dashboard
      await ref.read(storageProvider).saveMustChangePassword(false);
      ref.read(authServiceProvider).completaPrimoAccesso();
    } catch (e) {
      setState(() => _errorMessage = AppSnackbar.messageFor(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return PopScope(
      // Route bloccante: impedisce la navigazione indietro
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 400),
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Icon(
                        Icons.lock_reset,
                        size: 56,
                        color: theme.colorScheme.primary,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Imposta la tua password',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'È il tuo primo accesso. Scegli una password sicura.',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: Colors.grey.shade600,
                        ),
                      ),
                      const SizedBox(height: 24),

                      // Nuova password
                      TextFormField(
                        key: const ValueKey('primo_accesso_nuova_password'),
                        controller: _nuovaPasswordController,
                        obscureText: !_nuovaVisibile,
                        decoration: InputDecoration(
                          labelText: 'Nuova password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _nuovaVisibile
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () => setState(
                              () => _nuovaVisibile = !_nuovaVisibile,
                            ),
                          ),
                        ),
                        validator: validatePassword,
                      ),
                      const SizedBox(height: 12),

                      // Indicatori requisiti in tempo reale
                      _RequisitiPassword(
                        hasLength: _hasLength,
                        hasMaiuscola: _hasMaiuscola,
                        hasNumero: _hasNumero,
                        hasSpeciale: _hasSpeciale,
                      ),
                      const SizedBox(height: 12),

                      // Conferma password
                      TextFormField(
                        key: const ValueKey('primo_accesso_conferma_password'),
                        controller: _confermaPasswordController,
                        obscureText: !_confermaVisibile,
                        decoration: InputDecoration(
                          labelText: 'Conferma password',
                          prefixIcon: const Icon(Icons.lock_outline),
                          border: const OutlineInputBorder(),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _confermaVisibile
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            onPressed: () => setState(
                              () => _confermaVisibile = !_confermaVisibile,
                            ),
                          ),
                        ),
                        validator: (v) => validatePasswordConfirm(
                          v,
                          _nuovaPasswordController.text,
                        ),
                      ),

                      // Messaggio di errore
                      if (_errorMessage != null) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.red.shade50,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: Colors.red.shade200),
                          ),
                          child: Text(
                            _errorMessage!,
                            style: const TextStyle(color: Colors.red),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),

                      // Bottone conferma: disabilitato finché i requisiti non sono soddisfatti
                      Semantics(
                        label: 'Conferma nuova password',
                        child: ElevatedButton(
                          onPressed: (_loading || !_tuttiRequisiti)
                              ? null
                              : _conferma,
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
                              : const Text(
                                  'Conferma',
                                  style: TextStyle(fontSize: 16),
                                ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Indicatori visivi dei requisiti della password.
class _RequisitiPassword extends StatelessWidget {
  const _RequisitiPassword({
    required this.hasLength,
    required this.hasMaiuscola,
    required this.hasNumero,
    required this.hasSpeciale,
  });

  final bool hasLength;
  final bool hasMaiuscola;
  final bool hasNumero;
  final bool hasSpeciale;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _RequisitoRow(soddisfatto: hasLength, testo: 'Almeno 8 caratteri'),
        _RequisitoRow(soddisfatto: hasMaiuscola, testo: 'Almeno una lettera maiuscola'),
        _RequisitoRow(soddisfatto: hasNumero, testo: 'Almeno un numero'),
        _RequisitoRow(soddisfatto: hasSpeciale, testo: 'Almeno un carattere speciale'),
      ],
    );
  }
}

class _RequisitoRow extends StatelessWidget {
  const _RequisitoRow({
    required this.soddisfatto,
    required this.testo,
  });

  final bool soddisfatto;
  final String testo;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        children: [
          Icon(
            soddisfatto ? Icons.check_circle : Icons.radio_button_unchecked,
            size: 16,
            color: soddisfatto ? Colors.green : Colors.grey,
          ),
          const SizedBox(width: 6),
          Text(
            testo,
            style: TextStyle(
              fontSize: 12,
              color: soddisfatto ? Colors.green : Colors.grey,
            ),
          ),
        ],
      ),
    );
  }
}
