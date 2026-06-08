import 'package:flex_color_scheme/flex_color_scheme.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:frontend/core/router/router_provider.dart';
import 'package:frontend/core/theme/app_theme.dart';
import 'package:frontend/features/auth/domain/auth_provider.dart';
import 'package:frontend/shared/utils/app_snackbar.dart';
import 'package:shadcn_ui/shadcn_ui.dart';

/// Entry point dell'applicazione ITS Register.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting('it_IT', null);
  runApp(const ProviderScope(child: ItsRegisterApp()));
}

/// Widget radice dell'applicazione ITS Register.
///
/// Usa [ShadApp.router] come entry point per abilitare i componenti shadcn_ui
/// nell'intero albero dei widget. Il tema Material viene fornito tramite
/// [FlexThemeData.light] via [ShadApp.router.materialThemeBuilder].
class ItsRegisterApp extends ConsumerWidget {
  const ItsRegisterApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Attiva il listener di invalidazione sessione.
    // Quando l'utente fa logout, tutti i provider user-scoped vengono invalidati
    // automaticamente.
    ref.watch(authSessionResetProvider);

    return ScaffoldMessenger(
      key: appScaffoldMessengerKey,
      child: ShadApp.router(
        title: 'ITS Register',
        debugShowCheckedModeBanner: false,
        routerConfig: router,
        theme: ShadThemeData(
          colorScheme: const ShadSlateColorScheme.light(
            primary: AppTheme.primaryBurgundy,
            primaryForeground: Colors.white,
            secondary: AppTheme.primaryBurgundyLight,
            secondaryForeground: Colors.white,
          ),
          brightness: Brightness.light,
        ),
        materialThemeBuilder: (context, mTheme) {
          return FlexThemeData.light(
            colors: const FlexSchemeColor(
              primary: AppTheme.primaryBurgundy,
              secondary: AppTheme.primaryBurgundyLight,
            ),
            useMaterial3: true,
            subThemesData: const FlexSubThemesData(
              inputDecoratorBorderType: FlexInputBorderType.outline,
              inputDecoratorRadius: 8.0,
              elevatedButtonRadius: 8.0,
              cardRadius: 12.0,
            ),
          );
        },
      ),
    );
  }
}
