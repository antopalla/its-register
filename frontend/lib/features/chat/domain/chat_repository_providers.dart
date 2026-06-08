import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:frontend/core/network/dio_provider.dart';
import 'package:frontend/core/websocket/websocket_provider.dart';
import 'package:frontend/features/chat/data/http_chat_repository.dart';
import 'package:frontend/features/chat/data/http_contatti_chat_repository.dart';
import 'package:frontend/features/chat/data/http_conversazione_repository.dart';
import 'package:frontend/features/chat/domain/i_chat_repository.dart';
import 'package:frontend/features/chat/domain/i_contatti_chat_repository.dart';
import 'package:frontend/features/chat/domain/i_conversazione_repository.dart';
import 'package:frontend/shared/models/response/conversazione_response.dart';
import 'package:frontend/shared/models/response/utente_ridotto_response.dart';

final conversazioneRepositoryProvider =
    Provider<IConversazioneRepository>((ref) {
  return HttpConversazioneRepository(ref.watch(dioProvider));
});

final chatRepositoryProvider = Provider<IChatRepository>((ref) {
  return HttpChatRepository(ref.watch(webSocketProvider));
});

/// Provider per il repository contatti chat.
final contattiChatRepositoryProvider = Provider<IContattiChatRepository>((ref) {
  return HttpContattiChatRepository(ref.watch(dioProvider));
});

/// Provider asincrono per la lista dei contatti disponibili per la chat.
///
/// Filtra automaticamente per ruolo secondo le regole del backend.
/// Usato da NuovoGruppoScreen e NuovaDirettaScreen.
final contattiChatProvider =
    FutureProvider.autoDispose<List<UtenteRidottoResponse>>((ref) {
  return ref.watch(contattiChatRepositoryProvider).getContattiChat();
});

/// Conversazione da auto-selezionare nel [ChatShellScreen] al ritorno dalle
/// schermate di creazione (NuovaDirettaScreen, NuovoGruppoScreen).
///
/// Le schermate di creazione impostano questo provider prima di chiamare
/// `context.go(RouteConstants.chat)`. Il ChatShellScreen lo legge via
/// `ref.listen` e deseleziona il provider dopo la selezione.
final selectedChatProvider = StateProvider<ConversazioneResponse?>((ref) => null);
