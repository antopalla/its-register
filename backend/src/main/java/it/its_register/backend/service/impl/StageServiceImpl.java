package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.PresenzaStageRequest;
import it.its_register.backend.dto.request.StageRequest;
import it.its_register.backend.dto.request.AggiornaStageRequest;
import it.its_register.backend.dto.response.FirmaPresenzaStageResponse;
import it.its_register.backend.dto.response.PresenzaStageResponse;
import it.its_register.backend.dto.response.StageDetailResponse;
import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.dto.response.TutorAzDashboardResponse;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.ValidationException;
import it.its_register.backend.mapper.PresenzaStageMapper;
import it.its_register.backend.mapper.StageMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.ConversazioneService;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.StageService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalTime;
import java.time.temporal.ChronoUnit;
import java.util.List;

/**
 * Implementazione di {@link StageService} per la gestione degli stage.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class StageServiceImpl implements StageService {

    private final StageRepository         stageRepository;
    private final PresenzaStageRepository presenzaStageRepository;
    private final DiarioBordoRepository   diarioBordoRepository;
    private final UtenteRepository        utenteRepository;
    private final AziendaRepository       aziendaRepository;
    private final StageMapper             stageMapper;
    private final PresenzaStageMapper     presenzaStageMapper;
    private final CurrentUserService      currentUserService;
    private final ConversazioneService    conversazioneService;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public StageResponse crea(StageRequest request) {
        Studente studente = (Studente) utenteRepository.findById(request.getStudenteId())
                .orElseThrow(() -> new ResourceNotFoundException("Studente", request.getStudenteId()));

        if (!Integer.valueOf(2).equals(studente.getAnnoCorso())) {
            throw new ValidationException("annoCorso",
                    "Lo studente deve essere iscritto al secondo anno per effettuare lo stage");
        }

        Azienda azienda = aziendaRepository.findById(request.getAziendaId())
                .orElseThrow(() -> new ResourceNotFoundException("Azienda", request.getAziendaId()));

        Stage stage = Stage.builder()
                .studente(studente)
                .azienda(azienda)
                .dataInizio(request.getDataInizio())
                .dataFine(request.getDataFine())
                .oreTotali(request.getOreTotali())
                .stato(StatoStage.ATTIVO)
                .build();

        if (request.getTutorAziendaleId() != null) {
            TutorAziendale ta = (TutorAziendale) utenteRepository.findById(request.getTutorAziendaleId())
                    .orElseThrow(() -> new ResourceNotFoundException("TutorAziendale", request.getTutorAziendaleId()));
            stage.setTutorAziendale(ta);
        }

        stageRepository.save(stage);
        if (stage.getTutorAziendale() != null) {
            conversazioneService.creaOAggiungiAStageGruppo(stage.getTutorAziendale(), studente);
            utenteRepository.save(stage.getTutorAziendale());
        }
        log.info("Stage creato id={} per studente id={}", stage.getId(), studente.getId());
        return stageMapper.toDto(stage);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public StageResponse aggiorna(Long stageId, AggiornaStageRequest request) {
        Stage stage = stageRepository.findById(stageId)
                .orElseThrow(() -> new ResourceNotFoundException("Stage", stageId));

        stage.setDataInizio(request.getDataInizio());
        stage.setDataFine(request.getDataFine());
        stage.setOreTotali(request.getOreTotali());

        if (request.getTutorAziendaleId() != null) {
            TutorAziendale ta = (TutorAziendale) utenteRepository.findById(request.getTutorAziendaleId())
                    .orElseThrow(() -> new ResourceNotFoundException("TutorAziendale", request.getTutorAziendaleId()));
            stage.setTutorAziendale(ta);
        } else {
            stage.setTutorAziendale(null);
        }

        stageRepository.save(stage);
        log.info("Stage aggiornato id={}", stageId);
        return stageMapper.toDto(stage);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public StageResponse aggiornaStato(Long stageId, StatoStage nuovoStato) {
        Stage stage = stageRepository.findById(stageId)
                .orElseThrow(() -> new ResourceNotFoundException("Stage", stageId));
        stage.setStato(nuovoStato);
        stageRepository.save(stage);
        log.info("Stage id={} aggiornato a stato {}", stageId, nuovoStato);
        return stageMapper.toDto(stage);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public FirmaPresenzaStageResponse firmaPresenza(Long stageId, PresenzaStageRequest request) {
        Stage stage = caricaStageTutorAziendale(stageId);
        validaFirmaPresenza(request);

        PresenzaStage presenza = presenzaStageRepository.findByStageIdAndData(stageId, request.getData())
                .orElseGet(() -> PresenzaStage.builder()
                        .stage(stage)
                        .data(request.getData())
                        .build());
        presenza.setStage(stage);
        presenza.setData(request.getData());
        presenza.setFirmata(true);
        presenza.setPresente(Boolean.TRUE.equals(request.getPresente()));
        presenza.setOrarioIngresso(Boolean.TRUE.equals(request.getPresente()) ? request.getOrarioIngresso() : null);
        presenza.setOrarioUscita(Boolean.TRUE.equals(request.getPresente()) ? request.getOrarioUscita() : null);
        presenza.setNote(request.getNote());
        presenzaStageRepository.save(presenza);

        // Auto-archivio se monte ore raggiunto
        if (stage.getOreTotali() != null && stage.getStato() == StatoStage.ATTIVO) {
            List<PresenzaStage> presenze = presenzaStageRepository.findByStageIdOrderByDataDescIdDesc(stage.getId());
            int minutiTotali = presenze.stream()
                .filter(p -> p.isFirmata() && p.isPresente()
                    && p.getOrarioIngresso() != null && p.getOrarioUscita() != null)
                .mapToInt(p -> (int) ChronoUnit.MINUTES
                    .between(p.getOrarioIngresso(), p.getOrarioUscita()))
                .sum();
            if (minutiTotali / 60 >= stage.getOreTotali()) {
                stage.setStato(StatoStage.COMPLETATO);
                stageRepository.save(stage);
                log.info("Stage id={} auto-archiviato: ore effettuate {} >= oreTotali {}",
                    stage.getId(), minutiTotali / 60, stage.getOreTotali());
            }
        }

        return presenzaStageMapper.toFirmaDto(presenza);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<PresenzaStageResponse> ottieniPresenze(Long stageId) {
        Stage stage = caricaStageTutorAziendale(stageId);
        return presenzaStageMapper.toDtoList(
                presenzaStageRepository.findByStageIdOrderByDataDescIdDesc(stage.getId()));
    }

    /**
     * {@inheritDoc}
     */
    @Override
    public List<StageResponse> ottieniPerStudente(Long studenteId) {
        return stageMapper.toDtoList(stageRepository.findByStudenteId(studenteId));
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<StageResponse> ottieniMiei() {
        Long userId = currentUserService.getCurrentUserId();
        String ruolo = currentUserService.getCurrentUserRole();
        return switch (ruolo) {
            case "TUTOR_AZ" -> stageMapper.toDtoList(stageRepository.findByTutorAziendaleId(userId));
            case "STUDENTE"  -> stageMapper.toDtoList(
                    stageRepository.findByStudenteIdAndStato(userId, StatoStage.ATTIVO)
                            .stream()
                            .toList());
            default               -> stageMapper.toDtoList(stageRepository.findAll());
        };
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public TutorAzDashboardResponse ottieniDashboardTutorAziendale() {
        Long tutorAziendaleId = currentUserService.getCurrentUserId();
        long presenzeDaFirmare = stageRepository.countStageAttiviSenzaFirmaPerTutorAziendale(
                tutorAziendaleId,
                LocalDate.now());
        long diariDaValidare = diarioBordoRepository.countByTutorAziendaleAndStato(
                tutorAziendaleId,
                StatoDiarioBordo.INVIATO);

        return TutorAzDashboardResponse.builder()
                .presenzeDaFirmare((int) presenzeDaFirmare)
                .diariDaValidare((int) diariDaValidare)
                .build();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public StageDetailResponse ottieniDettaglioTutorAziendale(Long stageId) {
        Stage stage = caricaStageTutorAziendale(stageId);
        int diariDaValidare = (int) diarioBordoRepository.countByStageIdAndStato(stageId, StatoDiarioBordo.INVIATO);
        int presenzeDaFirmare = presenzaStageRepository.existsByStageIdAndData(stageId, LocalDate.now()) ? 0 : 1;

        return StageDetailResponse.builder()
                .id(stage.getId())
                .dataInizio(stage.getDataInizio())
                .dataFine(stage.getDataFine())
                .oreTotali(stage.getOreTotali())
                .stato(stage.getStato().name())
                .studenteId(stage.getStudente().getId())
                .studenteNome(stage.getStudente().getNome())
                .studenteCognome(stage.getStudente().getCognome())
                .aziendaId(stage.getAzienda().getId())
                .aziendaNome(stage.getAzienda().getRagioneSociale())
                .tutorAziendaleId(stage.getTutorAziendale() != null ? stage.getTutorAziendale().getId() : null)
                .tutorAziendaleNome(stage.getTutorAziendale() != null ? stage.getTutorAziendale().getNome() : null)
                .diariDaValidare(diariDaValidare)
                .presenzeDaFirmare(presenzeDaFirmare)
                .ultimaAttivita(risolviUltimaAttivita(stageId))
                .build();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void elimina(Long stageId) {
        Stage stage = stageRepository.findById(stageId)
                .orElseThrow(() -> new ResourceNotFoundException("Stage", stageId));
        TutorAziendale tutorAz = stage.getTutorAziendale();
        Studente studente = stage.getStudente();
        stageRepository.delete(stage);
        if (tutorAz != null) {
            conversazioneService.rimuoviDaStageGruppo(tutorAz, studente);
            utenteRepository.save(tutorAz);
        }
        log.info("Stage eliminato id={}", stageId);
    }

    private Stage caricaStageTutorAziendale(Long stageId) {
        Long tutorAziendaleId = currentUserService.getCurrentUserId();
        return stageRepository.findByIdAndTutorAziendaleId(stageId, tutorAziendaleId)
                .orElseThrow(() -> new ResourceNotFoundException("Stage", stageId));
    }

    private LocalDate risolviUltimaAttivita(Long stageId) {
        LocalDate ultimaPresenza = presenzaStageRepository.findFirstByStageIdOrderByDataDescIdDesc(stageId)
                .map(PresenzaStage::getData)
                .orElse(null);
        LocalDate ultimoDiario = diarioBordoRepository.findFirstByStageIdOrderByDataDescIdDesc(stageId)
                .map(DiarioBordo::getData)
                .orElse(null);

        if (ultimaPresenza == null) {
            return ultimoDiario;
        }
        if (ultimoDiario == null) {
            return ultimaPresenza;
        }
        return ultimaPresenza.isAfter(ultimoDiario) ? ultimaPresenza : ultimoDiario;
    }

    private void validaFirmaPresenza(PresenzaStageRequest request) {
        if (Boolean.TRUE.equals(request.getPresente())) {
            if (request.getOrarioIngresso() == null) {
                throw new ValidationException("orarioIngresso", "obbligatorio quando presente=true");
            }
            if (request.getOrarioUscita() == null) {
                throw new ValidationException("orarioUscita", "obbligatorio quando presente=true");
            }
            if (!haMinutiZero(request.getOrarioIngresso())) {
                throw new ValidationException("orarioIngresso", "deve avere minuti pari a 00");
            }
            if (!haMinutiZero(request.getOrarioUscita())) {
                throw new ValidationException("orarioUscita", "deve avere minuti pari a 00");
            }
            if (!request.getOrarioIngresso().isBefore(request.getOrarioUscita())) {
                throw new ValidationException("orarioUscita", "deve essere successivo all'orario di ingresso");
            }
            return;
        }

        if (request.getOrarioIngresso() != null) {
            throw new ValidationException("orarioIngresso", "deve essere assente quando presente=false");
        }
        if (request.getOrarioUscita() != null) {
            throw new ValidationException("orarioUscita", "deve essere assente quando presente=false");
        }
    }

    private boolean haMinutiZero(LocalTime orario) {
        return orario.getMinute() == 0;
    }
}
