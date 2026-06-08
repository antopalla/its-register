package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.DiarioBordoRequest;
import it.its_register.backend.dto.request.ValidaDiarioBordoRequest;
import it.its_register.backend.dto.response.DiarioBordoResponse;
import it.its_register.backend.dto.response.TutorAzDiarioEntryResponse;
import it.its_register.backend.event.DiarioBordoValidatoEvent;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.DiarioBordoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.DiarioBordoRepository;
import it.its_register.backend.repository.StageRepository;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.DiarioBordoService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;

/**
 * Implementazione di {@link DiarioBordoService} per il diario di bordo degli studenti in stage.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class DiarioBordoServiceImpl implements DiarioBordoService {

    private final DiarioBordoRepository     diarioBordoRepository;
    private final StageRepository           stageRepository;
    private final DiarioBordoMapper         diarioBordoMapper;
    private final CurrentUserService        currentUserService;
    private final ApplicationEventPublisher eventPublisher;

    /** {@inheritDoc} */
    @Override
    @Transactional
    public DiarioBordoResponse crea(Long stageId, DiarioBordoRequest request) {
        Stage stage = caricaStageStudenteAttivo(stageId);

        DiarioBordo voce = DiarioBordo.builder()
                .stage(stage)
                .data(request.getData())
                .attivita(request.getAttivita())
                .orarioInizio(request.getOrarioInizio())
                .orarioFine(request.getOrarioFine())
                .stato(StatoDiarioBordo.BOZZA)
                .build();
        diarioBordoRepository.save(voce);
        return diarioBordoMapper.toDto(voce);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public List<DiarioBordoResponse> ottieniPerStage(Long stageId) {
        Stage stage = caricaStageStudenteAttivo(stageId);
        return diarioBordoMapper.toDtoList(diarioBordoRepository.findByStageId(stage.getId()));
    }

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public List<TutorAzDiarioEntryResponse> ottieniPerStageTutorAziendale(Long stageId) {
        Long tutorAziendaleId = currentUserService.getCurrentUserId();
        stageRepository.findByIdAndTutorAziendaleId(stageId, tutorAziendaleId)
                .orElseThrow(() -> new ResourceNotFoundException("Stage", stageId));

        return diarioBordoRepository.findByStageIdOrderByPendingFirst(stageId)
                .stream()
                .map(this::toTutorAzEntry)
                .toList();
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public DiarioBordoResponse valida(Long diarioBordoId, ValidaDiarioBordoRequest request) {
        DiarioBordo voce = diarioBordoRepository.findById(diarioBordoId)
                .orElseThrow(() -> new ResourceNotFoundException("DiarioBordo", diarioBordoId));

        if (voce.getStage() != null) {
            voce.getStage().getId();
        }

        voce.setStato(StatoDiarioBordo.VALIDATO);
        voce.setOsservazioni(request.getOsservazioni());
        diarioBordoRepository.save(voce);

        // Pubblica l'evento dopo il save
        eventPublisher.publishEvent(new DiarioBordoValidatoEvent(this, voce));

        log.info("DiarioBordo id={} validato", diarioBordoId);
        return diarioBordoMapper.toDto(voce);
    }

    private TutorAzDiarioEntryResponse toTutorAzEntry(DiarioBordo diarioBordo) {
        return TutorAzDiarioEntryResponse.builder()
                .id(diarioBordo.getId())
                .stageId(diarioBordo.getStage().getId())
                .data(diarioBordo.getData())
                .stato(diarioBordo.getStato().name())
                .contenuto(diarioBordo.getAttivita())
                .osservazioni(diarioBordo.getOsservazioni())
                .build();
    }

    private Stage caricaStageStudenteAttivo(Long stageId) {
        Long studenteId = currentUserService.getCurrentUserId();
        return stageRepository.findByIdAndStudenteIdAndStato(stageId, studenteId, StatoStage.ATTIVO)
                .orElseThrow(() -> new ResourceNotFoundException("Stage", stageId));
    }
}
