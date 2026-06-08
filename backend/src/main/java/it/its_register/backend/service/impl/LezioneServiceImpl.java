package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.FirmaLezioneRequest;
import it.its_register.backend.dto.request.LezioneRequest;
import it.its_register.backend.dto.response.AssenzaResponse;
import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.dto.response.LezioniStatsResponse;
import it.its_register.backend.event.AssenzaRegistrataEvent;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.AssenzaMapper;
import it.its_register.backend.mapper.LezioneMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.pattern.strategy.CalendarioData;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.LezioneService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Duration;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/**
 * Implementazione di {@link LezioneService} per la gestione delle lezioni e del loro ciclo di vita.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class LezioneServiceImpl implements LezioneService {

    private final LezioneRepository   lezioneRepository;
    private final ModuloRepository    moduloRepository;
    private final EdizioneRepository  edizioneRepository;
    private final AssenzaRepository   assenzaRepository;
    private final AssenzaMapper       assenzaMapper;
    private final StudenteRepository  studenteRepository;
    private final DocenteModuloRepository docenteModuloRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final LezioneMapper       lezioneMapper;
    private final ApplicationEventPublisher eventPublisher;
    private final CurrentUserService  currentUserService;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<LezioneResponse> ottieniPerEdizione(Long edizioneId) {
        return lezioneMapper.toDtoList(lezioneRepository.findByEdizioneId(edizioneId));
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LezioneResponse crea(LezioneRequest request) {
        Modulo modulo = moduloRepository.findById(request.getModuloId())
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", request.getModuloId()));
        Edizione edizione = edizioneRepository.findById(request.getEdizioneId())
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", request.getEdizioneId()));

        // Guard TUTOR: verifica che il modulo sia associato all'edizione
        if ("TUTOR".equals(currentUserService.getCurrentUserRole())) {
            if (!docenteModuloRepository.existsByEdizioneIdAndModuloId(
                    request.getEdizioneId(), request.getModuloId())) {
                throw new ForbiddenException("Modulo non associato all'edizione per questo TUTOR");
            }
        }

        // Verifica ore disponibili — lancia ValidationException se il modulo è esaurito
        List<Lezione> esistenti = lezioneRepository.findByModuloIdAndEdizioneId(
                request.getModuloId(), request.getEdizioneId());
        long minutiUsati = esistenti.stream()
                .mapToLong(l -> Duration.between(l.getOrarioInizio(), l.getOrarioFine()).toMinutes())
                .sum();
        long minutiTotali = (long) modulo.getOreTotali() * 60;
        long minutiNuova = Duration.between(request.getOrarioInizio(), request.getOrarioFine()).toMinutes();
        if (minutiUsati + minutiNuova > minutiTotali) {
            throw new ValidationException(
                    "Il modulo " + modulo.getNome() + " ha esaurito le ore disponibili ("
                    + modulo.getOreTotali() + "h totali, " + (minutiUsati / 60) + "h già usate)");
        }

        // Guard sovrapposizione oraria nella stessa edizione
        if (lezioneRepository.existsOverlap(
                request.getEdizioneId(),
                request.getData(),
                request.getOrarioInizio(),
                request.getOrarioFine())) {
            throw new ValidationException(
                "Esiste già una lezione in questo orario per l'edizione selezionata");
        }

        Lezione lezione = Lezione.builder()
                .data(request.getData())
                .orarioInizio(request.getOrarioInizio())
                .orarioFine(request.getOrarioFine())
                .argomento(request.getArgomento())
                .esercizi(request.getEsercizi())
                .modulo(modulo)
                .edizione(edizione)
                .build();
        lezione.inizializzaStatoPianificata();
        if ("TUTOR".equals(currentUserService.getCurrentUserRole())) {
            Utente tutor = currentUserService.getCurrentUser();
            lezione.setTutore(tutor);
            lezione.setCfTutor(tutor.getCf());
        }

        lezioneRepository.save(lezione);
        log.info("Lezione creata id={}", lezione.getId());
        return lezioneMapper.toDto(lezione);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LezioneResponse aggiorna(Long id, LezioneRequest request) {
        Lezione lezione = lezioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Lezione", id));

        // Delega al pattern State
        lezione.modifica();

        lezione.setData(request.getData());
        lezione.setOrarioInizio(request.getOrarioInizio());
        lezione.setOrarioFine(request.getOrarioFine());
        lezione.setArgomento(request.getArgomento());
        lezione.setEsercizi(request.getEsercizi());

        // Guard sovrapposizione oraria
        if (lezioneRepository.existsOverlapExcluding(
                lezione.getEdizione().getId(),
                request.getData(),
                request.getOrarioInizio(),
                request.getOrarioFine(),
                lezione.getId())) {
            throw new ValidationException(
                "Esiste già una lezione in questo orario per l'edizione selezionata");
        }

        lezioneRepository.save(lezione);

        return lezioneMapper.toDto(lezione);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void elimina(Long id) {
        Lezione lezione = lezioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Lezione", id));
        // Solo le lezioni PIANIFICATE possono essere eliminate
        lezione.modifica();
        lezioneRepository.delete(lezione);
        log.info("Lezione eliminata id={}", id);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LezioneResponse avvia(Long id) {
        Lezione lezione = lezioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Lezione", id));

        lezione.avvia(); // PIANIFICATA --> IN_CORSO
        if ("TUTOR".equals(currentUserService.getCurrentUserRole())) {
            Utente tutor = currentUserService.getCurrentUser();
            lezione.setTutore(tutor);
            lezione.setCfTutor(tutor.getCf());
        }
        lezioneRepository.save(lezione);
        log.info("Lezione avviata id={}", id);
        return lezioneMapper.toDto(lezione);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LezioneResponse firma(Long id, FirmaLezioneRequest request) {
        Lezione lezione = lezioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Lezione", id));

        lezione.firma(); // IN_CORSO --> COMPLETATA
        if ("TUTOR".equals(currentUserService.getCurrentUserRole())) {
            Utente tutor = currentUserService.getCurrentUser();
            lezione.setTutore(tutor);
            lezione.setCfTutor(tutor.getCf());
        }
        lezioneRepository.save(lezione);

        // Persiste le assenze (logica invertita) e pubblica eventi per le notifiche
        if (request.getAssenze() != null) {
            for (var assenzaReq : request.getAssenze()) {
                Studente studente = studenteRepository.findById(assenzaReq.getStudenteId())
                        .orElseThrow(() -> new ResourceNotFoundException("Studente", assenzaReq.getStudenteId()));

                Assenza assenza = Assenza.builder()
                        .lezione(lezione)
                        .studente(studente)
                        .tipo(assenzaReq.getTipo())
                        .orarioInizio(assenzaReq.getOrarioInizio() != null
                                ? assenzaReq.getOrarioInizio() : lezione.getOrarioInizio())
                        .orarioFine(assenzaReq.getOrarioFine() != null
                                ? assenzaReq.getOrarioFine() : lezione.getOrarioFine())
                        .note(assenzaReq.getNote())
                        .build();
                assenzaRepository.save(assenza);

                // Pubblica l'evento dopo il save, il listener gestisce notifica + check soglia
                eventPublisher.publishEvent(new AssenzaRegistrataEvent(this, lezione, assenza));
            }
        }

        log.info("Lezione firmata id={}, assenze={}", id,
                request.getAssenze() != null ? request.getAssenze().size() : 0);
        return lezioneMapper.toDto(lezione);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public CalendarioData aggregaCalendario(Long edizioneId) {
        List<Lezione> lezioni = lezioneRepository.findByEdizioneId(edizioneId)
                .stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.PIANIFICATA
                          || l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                .sorted(java.util.Comparator.comparing(Lezione::getData))
                .toList();

        List<Modulo> moduli = docenteModuloRepository.findModuliByEdizioneId(edizioneId);

        // Costruisce mappa moduloId - CF docente per la serializzazione siciliafse1420
        Map<Long, String> moduloIdToDocenteCf = docenteModuloRepository
                .findByEdizioneId(edizioneId)
                .stream()
                .collect(Collectors.toMap(
                        dm -> dm.getModulo().getId(),
                        dm -> dm.getDocente().getCf() != null ? dm.getDocente().getCf() : "",
                        (existing, replacement) -> existing  // in caso di più docenti per modulo, usa il primo
                ));

        // Estrae CF del tutor: prima dal campo denormalizzato cfTutor (lezioni nuove),
        // poi fallback sulla relazione tutor
        String tutoreCf = lezioni.stream()
                .map(l -> {
                    if (l.getCfTutor() != null && !l.getCfTutor().isBlank()) {
                        return l.getCfTutor();
                    }
                    Utente tutore = l.getTutore();
                    return (tutore != null) ? tutore.getCf() : null;
                })
                .filter(cf -> cf != null && !cf.isBlank())
                .findFirst()
                .orElse("");

        return new CalendarioData(lezioni, moduli, moduloIdToDocenteCf, tutoreCf);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<LezioneResponse> mie() {
        String ruolo = currentUserService.getCurrentUserRole();
        Long userId  = currentUserService.getCurrentUserId();
        return switch (ruolo) {
            case "STUDENTE" -> {
                IscrizioneEdizione iscrizione = iscrizioneRepository
                    .findByStudenteIdAndStato(userId, StatoIscrizione.ATTIVA)
                    .orElseThrow(() -> new ResourceNotFoundException(
                        "Nessuna iscrizione attiva trovata per lo studente id: " + userId));
                Long edizioneId = iscrizione.getEdizione().getId();
                List<LezioneResponse> lezioni = lezioneMapper.toDtoList(
                    lezioneRepository.findByEdizioneId(edizioneId));

                // Arricchisce ogni lezione con le ore di assenza personali dello studente.
                // Una sola query aggregata
                java.util.Map<Long, Double> orePerLezione = assenzaRepository
                    .calcolaOrePerLezioneStudente(userId, edizioneId)
                    .stream()
                    .collect(java.util.stream.Collectors.toMap(
                        row -> (Long) row[0],
                        row -> row[1] != null ? ((Number) row[1]).doubleValue() : 0.0));

                yield lezioni.stream()
                    .map(l -> {
                        double ore = orePerLezione.getOrDefault(l.getId(), 0.0);
                        l.setOreAssenzaPersonale(ore);
                        return l;
                    })
                    .toList();
            }
            case "DOCENTE" -> {
                yield lezioneMapper.toDtoList(lezioneRepository.findScopedByDocenteId(userId));
            }
            default -> throw new ForbiddenException(
                "Endpoint /api/lezioni/mie disponibile solo per STUDENTE e DOCENTE");
        };
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public LezioneResponse aggiornaArgomento(Long id, String argomento, String esercizi) {
        Lezione lezione = lezioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Lezione", id));
        lezione.setArgomento(argomento);
        lezione.setEsercizi(esercizi);
        lezioneRepository.save(lezione);
        log.info("Argomento aggiornato per lezione id={}", id);
        return lezioneMapper.toDto(lezione);
    }

    // ── ottieniAssenzePerLezione ─────────────────────────────────────────────
    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<AssenzaResponse> ottieniAssenzePerLezione(Long lezioneId) {
        lezioneRepository.findById(lezioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Lezione", lezioneId));
        return assenzaMapper.toDtoList(assenzaRepository.findByLezioneId(lezioneId));
    }

    // ── statisticheLezioni ───────────────────────────────────────────────────
    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public LezioniStatsResponse statisticheLezioni() {
        List<Long> edizioniAttiveIds = edizioneRepository.findByStato(StatoEdizione.ATTIVA)
                .stream()
                .map(Edizione::getId)
                .toList();

        if (edizioniAttiveIds.isEmpty()) {
            return new LezioniStatsResponse(0L, 0L, 0L);
        }

        List<Lezione> lezioni = lezioneRepository.findByEdizioneIdIn(edizioniAttiveIds);

        long pianificate = lezioni.stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.PIANIFICATA)
                .count();
        long inCorso = lezioni.stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.IN_CORSO)
                .count();
        long completate = lezioni.stream()
                .filter(l -> l.getStatoEnum() == StatoLezioneEnum.COMPLETATA)
                .count();

        log.info("Statistiche lezioni: pianificate={}, inCorso={}, completate={}",
                 pianificate, inCorso, completate);
        return new LezioniStatsResponse(pianificate, inCorso, completate);
    }
}
