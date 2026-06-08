import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:frontend/core/mixins/validable_mixin.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/shared/models/request/password_dimenticata_request.dart';

/// Schermata di recupero password dimenticata.
///
/// Campo username. POST /api/auth/password-dimenticata.
/// Il backend risponde sempre HTTP 200 (no username enumeration).
/// Messaggio fisso: "Richiesta inoltrata alla segreteria."
class PasswordDimenticataScreen extends ConsumerStatefulWidget {
  const PasswordDimenticataScreen({super.key});

  @override
  ConsumerState<PasswordDimenticataScreen> createState() =>
      _PasswordDimenticataScreenState();
}

class _PasswordDimenticataScreenState
    extends ConsumerState<PasswordDimenticataScreen> with ValidableMixin {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  bool _loading = false;
  bool _inviato = false;

  @override
  void dispose() {
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _invia() async {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    setState(() => _loading = true);

    try {
      await ref.read(authRepositoryProvider).passwordDimenticata(
            PasswordDimenticataRequest(
              username: _usernameController.text.trim(),
            ),
          );
    } catch (_) {
      // Ignora gli errori: la risposta è sempre positiva (no username enumeration)
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
          _inviato = true;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Password dimenticata'),
        leading: BackButton(onPressed: () => context.pop()),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 400),
              child: _inviato
                  ? _buildConferma(context, theme)
                  : _buildForm(context, theme),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildConferma(BuildContext context, ThemeData theme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Icon(Icons.mark_email_read_outlined, size: 64, color: Colors.green),
        const SizedBox(height: 16),
        Text(
          'Richiesta inoltrata alla segreteria.',
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          'La segreteria ti fornirà le nuove credenziali.',
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(
            color: Colors.grey.shade600,
          ),
        ),
        const SizedBox(height: 24),
        ElevatedButton.icon(
          onPressed: () => context.pop(),
          icon: const Icon(Icons.arrow_back),
          label: const Text('Torna al login'),
        ),
      ],
    );
  }

  Widget _buildForm(BuildContext context, ThemeData theme) {
    return Form(
      key: _formKey,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Icon(Icons.lock_reset, size: 56, color: Colors.grey),
          const SizedBox(height: 16),
          Text(
            'Recupera accesso',
            textAlign: TextAlign.center,
            style: theme.textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Inserisci il tuo username. La segreteria riceverà '
            'la tua richiesta e ti fornirà le nuove credenziali.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: Colors.grey.shade600,
            ),
          ),
          const SizedBox(height: 24),

          TextFormField(
            controller: _usernameController,
            decoration: const InputDecoration(
              labelText: 'Username',
              prefixIcon: Icon(Icons.person_outline),
              border: OutlineInputBorder(),
            ),
            textInputAction: TextInputAction.done,
            autocorrect: false,
            onFieldSubmitted: (_) => _invia(),
            validator: (v) => validateRequired(v, fieldName: 'Username'),
          ),
          const SizedBox(height: 24),

          Semantics(
            label: 'Invia richiesta recupero password',
            child: ElevatedButton(
              onPressed: _loading ? null : _invia,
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
                  : const Text('Invia richiesta', style: TextStyle(fontSize: 16)),
            ),
          ),
        ],
      ),
    );
  }
}
