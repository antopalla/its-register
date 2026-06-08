package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.MessageRequest;
import it.its_register.backend.dto.request.StoricoRequest;
import it.its_register.backend.dto.response.MessageResponse;
import it.its_register.backend.dto.response.StoricoResponse;

/**
 * Servizio per la chat in tempo reale.
 */
public interface ChatService {

    /**
     * Persiste il messaggio e fa broadcast su /topic/chat/{conversazioneId}.
     * Crea notifica NUOVO_MESSAGGIO per i partecipanti offline.
     *
     * @param request            il messaggio da inviare
     * @param usernameMittente   lo username del mittente (dal Principal WebSocket)
     */
    MessageResponse inviaMessaggio(MessageRequest request, String usernameMittente);

    /**
     * Restituisce i messaggi successivi all'ultimoMessaggioId.
     * Usato al reconnect per recuperare i messaggi persi offline.
     */
    StoricoResponse storico(StoricoRequest request, String usernameMittente);
}
