import 'package:dio/dio.dart';
import 'package:frontend/core/network/api_constants.dart';
import 'package:frontend/features/chat/domain/i_contatti_chat_repository.dart';
import 'package:frontend/shared/models/response/utente_ridotto_response.dart';
import 'package:frontend/shared/repositories/base_repository.dart';

/// Implementazione REST di [IContattiChatRepository].
///
/// Chiama GET /api/users/contatti-chat: il backend restituisce
/// solo i contatti ammissibili per il ruolo dell'utente autenticato.
class HttpContattiChatRepository extends BaseRepository
    implements IContattiChatRepository {
  final Dio _dio;

  /// Crea il repository con il client [Dio] configurato.
  HttpContattiChatRepository(this._dio);

  /// Delega a BaseRepository.handleListResponse per il GET /api/users/contatti-chat.
  @override
  Future<List<UtenteRidottoResponse>> getContattiChat() async {
    try {
      final response = await _dio.get<dynamic>(ApiConstants.contattiChat);
      return handleListResponse(response, UtenteRidottoResponse.fromJson);
    } on DioException catch (e) {
      throw handleDioError(e);
    }
  }
}
