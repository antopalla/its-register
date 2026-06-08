package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.ConversazioneRequest;
import it.its_register.backend.dto.request.PartecipanteRequest;
import it.its_register.backend.dto.response.ConversazioneResponse;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.ConversazioneMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.ConversazioneService;
import it.its_register.backend.service.definition.CurrentUserService;
import jakarta.persistence.DiscriminatorValue;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * Implementazione di {@link ConversazioneService} per la gestione delle conversazioni.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class ConversazioneServiceImpl implements ConversazioneService {

    private final ConversazioneRepository             conversazioneRepository;
    private final ConversazionePartecipanteRepository partecipanteRepository;
    private final UtenteRepository                    utenteRepository;
    private final ConversazioneMapper                 conversazioneMapper;
    private final CurrentUserService                  currentUserService;
    private final MessaggioRepository                 messaggioRepository;

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public List<ConversazioneResponse> ottieniMie() {
        Long userId = currentUserService.getCurrentUserId();
        List<ConversazioneResponse> list =
                conversazioneMapper.toDtoList(conversazioneRepository.findByPartecipanteUtenteIdFetch(userId));

        List<Long> ids = list.stream().map(ConversazioneResponse::getId).toList();
        if (!ids.isEmpty()) {
            Map<Long, LocalDateTime> tsMap = new HashMap<>();
            messaggioRepository.findLatestTimestampByConversazioneIds(ids)
                    .forEach(row -> tsMap.put((Long) row[0], (LocalDateTime) row[1]));
            list.forEach(r -> r.setUltimoMessaggioTimestamp(tsMap.get(r.getId())));
        }
        return list;
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public ConversazioneResponse crea(ConversazioneRequest request) {
        Utente creatore = currentUserService.getCurrentUserReference();
        Long myId = currentUserService.getCurrentUserId();

        // Verifica ruolo per conversazioni DIRETTE
        if (request.getTipo() == TipoConversazione.DIRETTA
                && request.getPartecipantiIds() != null
                && request.getPartecipantiIds().size() == 1) {
            Long altroId = request.getPartecipantiIds().get(0);
            Utente altro = utenteRepository.findById(altroId)
                    .orElseThrow(() -> new ResourceNotFoundException("Utente", altroId));
            String callerRole = currentUserService.getCurrentUserRole(); // formato grezzo senza "ROLE_" (es. "ADMIN")
            String callerDisc = callerRole.replace("ROLE_", "");
            String altroDisc = altro.getClass().getAnnotation(DiscriminatorValue.class).value();
            if (!isRoleAllowed(callerDisc, altroDisc)) {
                throw new ForbiddenException("Ruolo non ammesso in questa conversazione");
            }

            // DIRETTA con esattamente un altro partecipante
            Optional<Conversazione> esistente = conversazioneRepository.findDirettaTra(myId, altroId);
            if (esistente.isPresent()) {
                return conversazioneMapper.toDto(esistente.get());
            }
        }

        Conversazione conv = Conversazione.builder()
                .tipo(request.getTipo())
                .nome(request.getNome())
                .creatore(creatore)
                .dataCreazione(LocalDateTime.now())
                .build();
        conversazioneRepository.save(conv);

        // Aggiunge il creatore come ADMIN_GRUPPO
        aggiungiPartecipante(conv, creatore, RuoloPartecipante.ADMIN_GRUPPO);

        // Aggiunge gli altri partecipanti
        if (request.getPartecipantiIds() != null) {
            for (Long idPartecipante : request.getPartecipantiIds()) {
                Utente partecipante = utenteRepository.findById(idPartecipante)
                        .orElseThrow(() -> new ResourceNotFoundException("Utente", idPartecipante));
                if (!idPartecipante.equals(currentUserService.getCurrentUserId())) {
                    aggiungiPartecipante(conv, partecipante, RuoloPartecipante.MEMBRO);
                }
            }
        }

        log.info("Conversazione creata id={}, tipo={}", conv.getId(), conv.getTipo());
        return conversazioneMapper.toDto(conv);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public ConversazioneResponse aggiungiPartecipante(Long conversazioneId,
                                                       PartecipanteRequest request) {
        Conversazione conv = conversazioneRepository.findById(conversazioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Conversazione", conversazioneId));
        Utente utente = utenteRepository.findById(request.getUtenteId())
                .orElseThrow(() -> new ResourceNotFoundException("Utente", request.getUtenteId()));

        aggiungiPartecipante(conv, utente, RuoloPartecipante.MEMBRO);
        return conversazioneMapper.toDto(conv);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public void elimina(Long id) {
        Conversazione conv = conversazioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Conversazione", id));

        if (conv.getTipo() == TipoConversazione.GRUPPO) {
            throw new ValidationException("tipo", "Le chat di gruppo non possono essere eliminate manualmente");
        }

        Long userId = currentUserService.getCurrentUserId();
        if (!partecipanteRepository.existsByConversazioneIdAndUtenteId(id, userId)) {
            throw new ForbiddenException("Non sei partecipante di questa conversazione");
        }

        conversazioneRepository.delete(conv);
        log.info("Conversazione DIRETTA eliminata id={} da utente={}", id, userId);
    }

    /** {@inheritDoc} */
    @Override
    public void creaOAggiungiAStageGruppo(TutorAziendale tutorAz, Studente studente) {
        Conversazione conv = tutorAz.getConversazioneStage();
        if (conv == null) {
            conv = Conversazione.builder()
                    .tipo(TipoConversazione.GRUPPO)
                    .nome("Stage " + tutorAz.getNome() + " " + tutorAz.getCognome())
                    .creatore(tutorAz)
                    .dataCreazione(LocalDateTime.now())
                    .build();
            conversazioneRepository.save(conv);
            aggiungiPartecipante(conv, tutorAz, RuoloPartecipante.ADMIN_GRUPPO);
            tutorAz.setConversazioneStage(conv);
        }
        if (!partecipanteRepository.existsByConversazioneIdAndUtenteId(conv.getId(), studente.getId())) {
            aggiungiPartecipante(conv, studente, RuoloPartecipante.MEMBRO);
        }
        log.info("Studente id={} aggiunto a chat stage TUTOR_AZ id={}", studente.getId(), tutorAz.getId());
    }

    /** {@inheritDoc} */
    @Override
    public void rimuoviDaStageGruppo(TutorAziendale tutorAz, Studente studente) {
        Conversazione conv = tutorAz.getConversazioneStage();
        if (conv == null) {
            return;
        }
        partecipanteRepository.findByConversazioneIdAndUtenteId(conv.getId(), studente.getId())
                .ifPresent(partecipanteRepository::delete);
        long membriRimasti = partecipanteRepository.countByConversazioneIdAndRuolo(conv.getId(), RuoloPartecipante.MEMBRO);
        if (membriRimasti == 0) {
            tutorAz.setConversazioneStage(null);
            conversazioneRepository.delete(conv);
            log.info("Chat stage TUTOR_AZ id={} eliminata (nessun MEMBRO rimasto)", tutorAz.getId());
        }
    }

    private void aggiungiPartecipante(Conversazione conv, Utente utente, RuoloPartecipante ruolo) {
        ConversazionePartecipante p = ConversazionePartecipante.builder()
                .conversazione(conv)
                .utente(utente)
                .ruolo(ruolo)
                .dataIngresso(LocalDateTime.now())
                .build();
        partecipanteRepository.save(p);
    }

    /**
     * Matrice CHAT-RUOLO-01/02: true se caller (@DiscriminatorValue senza prefisso ROLE_)
     * può aprire una chat DIRETTA con altro.
     */
    private boolean isRoleAllowed(String caller, String altro) {
        return switch (caller) {
            case "ADMIN"    -> true;
            case "TUTOR"    -> List.of("ADMIN", "TUTOR_AZ", "DOCENTE", "STUDENTE").contains(altro);
            case "DOCENTE"  -> List.of("ADMIN", "TUTOR", "TUTOR_AZ", "DOCENTE").contains(altro);
            case "TUTOR_AZ" -> List.of("ADMIN", "TUTOR").contains(altro);
            case "STUDENTE" -> List.of("TUTOR", "TUTOR_AZ").contains(altro);
            default         -> false;
        };
    }
}

