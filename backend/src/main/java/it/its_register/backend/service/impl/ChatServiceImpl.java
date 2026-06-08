package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.MessageRequest;
import it.its_register.backend.dto.request.StoricoRequest;
import it.its_register.backend.dto.response.MessageResponse;
import it.its_register.backend.dto.response.StoricoResponse;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.MessaggioMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.ChatService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.messaging.simp.SimpMessagingTemplate;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;

/**
 * Implementazione di {@link ChatService} per la chat in tempo reale via WebSocket.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ChatServiceImpl implements ChatService {

    private final MessaggioRepository             messaggioRepository;
    private final ConversazioneRepository         conversazioneRepository;
    private final ConversazionePartecipanteRepository partecipanteRepository;
    private final NotificaRepository              notificaRepository;
    private final UtenteRepository                utenteRepository;
    private final MessaggioMapper                 messaggioMapper;
    private final SimpMessagingTemplate           messagingTemplate;

    /** {@inheritDoc} */
    @Override
    @Transactional
    public MessageResponse inviaMessaggio(MessageRequest request, String usernameMittente) {
        Conversazione conv = conversazioneRepository.findById(request.conversazioneId())
                .orElseThrow(() -> new ResourceNotFoundException("Conversazione", request.conversazioneId()));

        Utente mittente = utenteRepository.findByUsername(usernameMittente)
                .orElseThrow(() -> new ResourceNotFoundException("Utente", usernameMittente));

        // Verifica che il mittente sia partecipante della conversazione
        if (!partecipanteRepository.existsByConversazioneIdAndUtenteId(conv.getId(), mittente.getId())) {
            throw new ForbiddenException("Non sei partecipante di questa conversazione");
        }

        Messaggio messaggio = Messaggio.builder()
                .conversazione(conv)
                .mittente(mittente)
                .testo(request.testo())
                .timestamp(LocalDateTime.now())
                .build();
        messaggioRepository.save(messaggio);

        MessageResponse response = messaggioMapper.toDto(messaggio);

        // Broadcast live a tutti i subscriber del canale
        messagingTemplate.convertAndSend("/topic/chat/" + conv.getId(), response);

        // Notifica NUOVO_MESSAGGIO per i partecipanti offline (non il mittente)
        conv.getPartecipanti().stream()
                .filter(p -> p.getDataUscita() == null)
                .filter(p -> !p.getUtente().getId().equals(mittente.getId()))
                .forEach(p -> {
                    Notifica notifica = Notifica.builder()
                            .destinatario(p.getUtente())
                            .tipo(TipoNotifica.NUOVO_MESSAGGIO)
                            .titolo("Nuovo messaggio da " + mittente.getNome())
                            .corpo(request.testo().length() > 50
                                    ? request.testo().substring(0, 50) + "..." : request.testo())
                            .priorita(Priorita.NORMALE)
                            .build();
                    notificaRepository.save(notifica);
                });

        log.debug("Messaggio inviato in conversazione id={}", conv.getId());
        return response;
    }

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public StoricoResponse storico(StoricoRequest request, String usernameMittente) {
        Conversazione conv = conversazioneRepository.findById(request.conversazioneId())
                .orElseThrow(() -> new ResourceNotFoundException("Conversazione", request.conversazioneId()));

        Utente utente = utenteRepository.findByUsername(usernameMittente)
                .orElseThrow(() -> new ResourceNotFoundException("Utente", usernameMittente));

        if (!partecipanteRepository.existsByConversazioneIdAndUtenteId(conv.getId(), utente.getId())) {
            throw new ForbiddenException("Non sei partecipante di questa conversazione");
        }

        List<Messaggio> messaggi;
        if (request.ultimoMessaggioId() != null && request.ultimoMessaggioId() > 0) {
            messaggi = messaggioRepository
                    .findByConversazioneIdAndIdGreaterThanOrderByTimestampAsc(
                            conv.getId(), request.ultimoMessaggioId());
        } else {
            messaggi = messaggioRepository.findTop50ByConversazioneIdOrderByTimestampAsc(conv.getId());
        }

        return new StoricoResponse(conv.getId(), messaggioMapper.toDtoList(messaggi), false);
    }
}
