import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:frontend/features/auth/domain/authenticated_auth_provider.dart';
import 'package:frontend/shared/models/request/cambio_password_request.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';

/// Schermata cambio password dalla sezione profilo.
///
/// Campi: password attuale, nuova password, conferma.
/// Errore inline se la password attuale è errata (HTTP 400).
/// SnackBar verde al completamento.
/// Chiama [POST /api/auth/cambia-password].
class CambioPasswordScreen extends ConsumerStatefulWidget {
  const CambioPasswordScreen({super.key});

  @override
  ConsumerState<CambioPasswordScreen> createState() =>
      _CambioPasswordScreenState();
}

class _CambioPasswordScreenState extends ConsumerState<CambioPasswordScreen>
    with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _attualeController = TextEditingController();
  final _nuovaController = TextEditingController();
  final _confermaController = TextEditingController();
  bool _attualeVisibile = false;
  bool _nuovaVisibile = false;
  bool _confermaVisibile = false;
  bool _loading = false;
  String? _errorAttuale;

  @override
  void dispose() {
    _attualeController.dispose();
    _nuovaController.dispose();
    _confermaController.dispose();
    super.dispose();
  }

  Future<void> _salva() async {
    setState(() => _errorAttuale = null);
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _loading = true);

    try {
      await ref.read(authenticatedAuthRepositoryProvider).cambiaPassword(
            CambioPasswordRequest(
              passwordAttuale: _attualeController.text,
              nuovaPassword: _nuovaController.text,
              confermaPassword: _confermaController.text,
            ),
          );
      if (mounted) {
        AppSnackbar.showSuccess(context, 'Password aggiornata con successo');
        // Pulisce i campi
        _attualeController.clear();
        _nuovaController.clear();
        _confermaController.clear();
      }
    } catch (e) {
      setState(() => _errorAttuale = AppSnackbar.messageFor(e));
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cambia password')),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Password attuale
                TextFormField(
                  key: const ValueKey('cambio_password_attuale'),
                  controller: _attualeController,
                  obscureText: !_attualeVisibile,
                  decoration: InputDecoration(
                    labelText: 'Password attuale',
                    prefixIcon: const Icon(Icons.lock_outline),
                    border: const OutlineInputBorder(),
                    errorText: _errorAttuale,
                    suffixIcon: IconButton(
                      icon: Icon(
                        _attualeVisibile
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () => setState(
                        () => _attualeVisibile = !_attualeVisibile,
                      ),
                    ),
                  ),
                  onChanged: (_) {
                    if (_errorAttuale != null) {
                      setState(() => _errorAttuale = null);
                    }
                  },
                  validator: (v) =>
                      validateRequired(v, fieldName: 'Password attuale'),
                ),
                const SizedBox(height: 16),

                // Nuova password
                TextFormField(
                  key: const ValueKey('cambio_password_nuova'),
                  controller: _nuovaController,
                  obscureText: !_nuovaVisibile,
                  decoration: InputDecoration(
                    labelText: 'Nuova password',
                    prefixIcon: const Icon(Icons.lock_reset_outlined),
                    border: const OutlineInputBorder(),
                    suffixIcon: IconButton(
                      icon: Icon(
                        _nuovaVisibile
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: () =>
                          setState(() => _nuovaVisibile = !_nuovaVisibile),
                    ),
                  ),
                  validator: validatePassword,
                ),
                const SizedBox(height: 16),

                // Conferma nuova password
                TextFormField(
                  key: const ValueKey('cambio_password_conferma'),
                  controller: _confermaController,
                  obscureText: !_confermaVisibile,
                  decoration: InputDecoration(
                    labelText: 'Conferma nuova password',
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
                  validator: (v) =>
                      validatePasswordConfirm(v, _nuovaController.text),
                ),
                const SizedBox(height: 24),

                Semantics(
                  label: 'Salva nuova password',
                  child: ElevatedButton(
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
                        : const Text(
                            'Salva password',
                            style: TextStyle(fontSize: 16),
                          ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
