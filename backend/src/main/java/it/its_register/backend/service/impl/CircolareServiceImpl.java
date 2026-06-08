package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.CircolareRequest;
import it.its_register.backend.dto.response.CircolareResponse;
import it.its_register.backend.event.CircolarePublicataEvent;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.CircolareMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CircolareService;
import it.its_register.backend.service.definition.CurrentUserService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Implementazione di {@link CircolareService} per la gestione delle circolari.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class CircolareServiceImpl implements CircolareService {

    private final CircolareRepository            circolareRepository;
    private final CircolareDestinatarioRepository destinatarioRepository;
    private final UtenteRepository               utenteRepository;
    private final EdizioneRepository             edizioneRepository;
    private final CircolareMapper                circolareMapper;
    private final CurrentUserService             currentUserService;
    private final ApplicationEventPublisher      eventPublisher;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public CircolareResponse pubblica(CircolareRequest request) {
        Utente autore = currentUserService.getCurrentUserReference();

        Circolare circolare = Circolare.builder()
                .titolo(request.getTitolo())
                .corpo(request.getCorpo())
                .priorita(request.getPriorita())
                .dataPubblicazione(LocalDateTime.now())
                .autore(autore)
                .build();
        circolareRepository.save(circolare);

        // Costruisce i destinatari e risolve la lista utenti reali
        List<Utente> destinatariRisolti = new ArrayList<>();
        for (var destReq : request.getDestinatari()) {
            CircolareDestinatario dest = CircolareDestinatario.builder()
                    .circolare(circolare)
                    .tipo(destReq.getTipo())
                    .ruolo(destReq.getRuolo())
                    .build();

            if (destReq.getEdizioneId() != null) {
                dest.setEdizione(edizioneRepository.findById(destReq.getEdizioneId())
                        .orElseThrow(() -> new ResourceNotFoundException("Edizione", destReq.getEdizioneId())));
            }
            if (destReq.getUtenteId() != null) {
                dest.setUtente(utenteRepository.findById(destReq.getUtenteId())
                        .orElseThrow(() -> new ResourceNotFoundException("Utente", destReq.getUtenteId())));
            }
            destinatarioRepository.save(dest);

            // Risolve i destinatari reali per l'evento
            destinatariRisolti.addAll(risolviDestinatari(dest));
        }

        // Pubblica dopo il save — il listener crea notifiche e push WebSocket
        eventPublisher.publishEvent(new CircolarePublicataEvent(this, circolare, destinatariRisolti));

        log.info("Circolare pubblicata id={}, {} destinatari", circolare.getId(), destinatariRisolti.size());
        return circolareMapper.toDto(circolare);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<CircolareResponse> ottieniVisibili() {
        Long userId = currentUserService.getCurrentUserId();
        String ruolo = currentUserService.getCurrentUserRole();

        // Recupera l'edizione attiva dell'utente se studente
        Long edizioneId = null;

        return circolareMapper.toDtoList(
                circolareRepository.findVisibiliPerUtente(userId, ruolo, edizioneId));
    }

    private List<Utente> risolviDestinatari(CircolareDestinatario dest) {
        return switch (dest.getTipo()) {
            case TUTTI    -> utenteRepository.findByAttivoTrue();
            case UTENTE   -> dest.getUtente() != null ? List.of(dest.getUtente()) : List.of();
            case RUOLO    -> {
                if (dest.getRuolo() == null) yield List.of();
                // Cerca per discriminatore tramite query generica
                yield utenteRepository.findByAttivoTrue().stream()
                        .filter(u -> {
                            var dv = u.getClass().getAnnotation(jakarta.persistence.DiscriminatorValue.class);
                            return dv != null && dv.value().equals(dest.getRuolo());
                        })
                        .toList();
            }
            case EDIZIONE -> dest.getEdizione() != null
                    ? new ArrayList<>(utenteRepository.findByAttivoTrue().stream()
                        .filter(u -> u instanceof Studente)
                        .toList())
                    : List.of();
        };
    }
}
