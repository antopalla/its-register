package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.VotoRequest;
import it.its_register.backend.dto.response.VotoResponse;
import it.its_register.backend.event.VotoPubblicatoEvent;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.VotoMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.VotoService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.context.ApplicationEventPublisher;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

/**
 * Implementazione di {@link VotoService} per la gestione dei voti.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class VotoServiceImpl implements VotoService {

    private final VotoRepository    votoRepository;
    private final UtenteRepository  utenteRepository;
    private final ModuloRepository  moduloRepository;
    private final VotoMapper        votoMapper;
    private final ApplicationEventPublisher eventPublisher;
    private final DocenteModuloRepository docenteModuloRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final CurrentUserService currentUserService;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public VotoResponse inserisci(VotoRequest request) {
        Long docenteId = currentUserService.getCurrentUserId();
        Studente studente = (Studente) utenteRepository.findById(request.getStudenteId())
                .orElseThrow(() -> new ResourceNotFoundException("Studente", request.getStudenteId()));
        Modulo modulo = moduloRepository.findById(request.getModuloId())
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", request.getModuloId()));

        // Controllo enrollment: lo studente deve essere iscritto a un'edizione del modulo
        // che appartiene realmente al docente corrente.
        List<Long> edizioneIds = docenteModuloRepository.findEdizioneIdsByDocenteIdAndModuloId(
                docenteId, request.getModuloId());
        boolean iscritto = edizioneIds.stream()
                .anyMatch(eid -> iscrizioneRepository.existsByStudenteIdAndEdizioneId(request.getStudenteId(), eid));
        if (!iscritto) {
            throw new ForbiddenException("Lo studente non è iscritto all'edizione di questo modulo");
        }

        Voto voto = Voto.builder()
                .studente(studente)
                .modulo(modulo)
                .valore(request.getValore())
                .tipo(request.getTipo())
                .data(LocalDate.now())
                .note(request.getNote())
                .build();
        votoRepository.save(voto);

        // Notifica lo studente dopo il save
        eventPublisher.publishEvent(new VotoPubblicatoEvent(this, voto, studente));

        log.info("Voto inserito per studente id={}, modulo id={}, valore={}", studente.getId(), modulo.getId(), voto.getValore());
        return votoMapper.toDto(voto);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<VotoResponse> ottieniPerStudente(Long studenteId) {
        String ruolo = currentUserService.getCurrentUserRole();
        if (!"DOCENTE".equals(ruolo)) {
            return votoMapper.toDtoList(votoRepository.findByStudenteId(studenteId));
        }

        return votoMapper.toDtoList(
                votoRepository.findVisibleByStudenteIdAndDocenteId(
                        studenteId,
                        currentUserService.getCurrentUserId()));
    }
}
