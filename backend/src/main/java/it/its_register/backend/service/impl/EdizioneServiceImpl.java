package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.AggiornaMontOreRequest;
import it.its_register.backend.dto.request.DocenteModuloRequest;
import it.its_register.backend.dto.request.EdizioneRequest;
import it.its_register.backend.dto.request.IscrizioneRequest;
import it.its_register.backend.dto.response.DocenteConTotaleOreResponse;
import it.its_register.backend.dto.response.DocenteModuloResponse;
import it.its_register.backend.dto.response.EdizioneResponse;
import it.its_register.backend.dto.response.IscrizioneEdizioneResponse;
import it.its_register.backend.dto.response.ModuloResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.DocenteModuloMapper;
import it.its_register.backend.mapper.EdizioneMapper;
import it.its_register.backend.mapper.IscrizioneEdizioneMapper;
import it.its_register.backend.mapper.ModuloMapper;
import it.its_register.backend.mapper.StudenteMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.EdizioneService;

import java.util.Map;
import java.util.LinkedHashMap;
import java.util.stream.Collectors;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.List;

/**
 * Implementazione di {@link EdizioneService} per la gestione delle edizioni del corso.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class EdizioneServiceImpl implements EdizioneService {

    private final EdizioneRepository           edizioneRepository;
    private final FinanziamentoRepository      finanziamentoRepository;
    private final StudenteRepository           studenteRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final ModuloRepository             moduloRepository;
    private final DocenteModuloRepository      docenteModuloRepository;
    private final UtenteRepository             utenteRepository;
    private final EdizioneMapper               edizioneMapper;
    private final IscrizioneEdizioneMapper     iscrizioneMapper;
    private final DocenteModuloMapper          docenteModuloMapper;
    private final ModuloMapper                 moduloMapper;
    private final StudenteMapper               studenteMapper;
    private final CurrentUserService           currentUserService;

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public List<EdizioneResponse> ottieniTutte() {
        if ("DOCENTE".equals(currentUserService.getCurrentUserRole())) {
            return docenteModuloRepository.findByDocenteId(currentUserService.getCurrentUserId())
                    .stream()
                    .collect(Collectors.toMap(
                            dm -> dm.getEdizione().getId(),
                            DocenteModulo::getEdizione,
                            (left, right) -> left,
                            LinkedHashMap::new
                    ))
                    .values()
                    .stream()
                    .map(edizioneMapper::toDto)
                    .toList();
        }
        return edizioneMapper.toDtoList(edizioneRepository.findAll());
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public EdizioneResponse crea(EdizioneRequest request) {
        Edizione edizione = Edizione.builder()
                .nome(request.getNome())
                .annoAccademico(request.getAnnoAccademico())
                .stato(request.getStato())
                .build();

        if (request.getFinanziamentoId() != null) {
            Finanziamento fin = finanziamentoRepository.findById(request.getFinanziamentoId())
                    .orElseThrow(() -> new ResourceNotFoundException("Finanziamento", request.getFinanziamentoId()));
            edizione.setFinanziamento(fin);
        }

        edizioneRepository.save(edizione);
        log.info("Edizione creata: nome={}", edizione.getNome());
        return edizioneMapper.toDto(edizione);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public EdizioneResponse aggiorna(Long id, EdizioneRequest request) {
        Edizione edizione = edizioneRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", id));
        edizione.setNome(request.getNome());
        edizione.setAnnoAccademico(request.getAnnoAccademico());
        edizione.setStato(request.getStato());
        edizioneRepository.save(edizione);
        return edizioneMapper.toDto(edizione);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public void elimina(Long id) {
        if (!edizioneRepository.existsById(id)) {
            throw new ResourceNotFoundException("Edizione", id);
        }
        edizioneRepository.deleteById(id);
        log.info("Edizione eliminata: id={}", id);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public IscrizioneEdizioneResponse iscriviStudente(Long edizioneId, IscrizioneRequest request) {
        Edizione edizione = edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));

        Studente studente = (Studente) utenteRepository.findById(request.getStudenteId())
                .orElseThrow(() -> new ResourceNotFoundException("Studente", request.getStudenteId()));

        // Controlla se già iscritto attivamente
        iscrizioneRepository.findByStudenteIdAndStato(studente.getId(), StatoIscrizione.ATTIVA)
                .ifPresent(i -> { throw new ConflictException("Lo studente è già iscritto attivamente a un'edizione"); });

        IscrizioneEdizione iscrizione = IscrizioneEdizione.builder()
                .studente(studente)
                .edizione(edizione)
                .stato(StatoIscrizione.ATTIVA)
                .dataIscrizione(LocalDate.now())
                .build();
        iscrizioneRepository.save(iscrizione);

        log.info("Studente id={} iscritto a edizione id={}", studente.getId(), edizioneId);
        return iscrizioneMapper.toDto(iscrizione);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional
    public DocenteModuloResponse assegnaDocente(Long edizioneId, DocenteModuloRequest request) {
        Edizione edizione = edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));
        Modulo modulo = moduloRepository.findById(request.getModuloId())
                .orElseThrow(() -> new ResourceNotFoundException("Modulo", request.getModuloId()));
        Docente docente = (Docente) utenteRepository.findById(request.getDocenteId())
                .orElseThrow(() -> new ResourceNotFoundException("Docente", request.getDocenteId()));

        DocenteModulo dm = DocenteModulo.builder()
                .edizione(edizione)
                .modulo(modulo)
                .docente(docente)
                .oreAssegnate(request.getOreAssegnate())
                .build();
        docenteModuloRepository.save(dm);

        log.info("Docente id={} assegnato a modulo id={} in edizione id={}", docente.getId(), modulo.getId(), edizioneId);
        return docenteModuloMapper.toDto(dm);
    }

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public List<ModuloResponse> ottieniModuli(Long edizioneId) {
        edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));
        final List<Modulo> moduli = "DOCENTE".equals(currentUserService.getCurrentUserRole())
                ? docenteModuloRepository.findModuliByEdizioneIdAndDocenteId(
                        edizioneId,
                        currentUserService.getCurrentUserId())
                : docenteModuloRepository.findModuliByEdizioneId(edizioneId);
        return moduli
                .stream().map(moduloMapper::toDto).toList();
    }

    /** {@inheritDoc} */
    @Override
    @Transactional(readOnly = true)
    public List<IscrizioneEdizioneResponse> ottieniIscrizioni(Long edizioneId) {
        edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));
        return iscrizioneRepository.findByEdizioneId(edizioneId)
                .stream().map(iscrizioneMapper::toDto).toList();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<DocenteModuloResponse> ottieniAssignments(Long edizioneId) {
        edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));
        return docenteModuloMapper.toDtoList(docenteModuloRepository.findByEdizioneId(edizioneId));
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public DocenteModuloResponse aggiornaOreAssegnate(Long edizioneId, Long assignmentId, AggiornaMontOreRequest request) {
        DocenteModulo assignment = docenteModuloRepository.findByIdAndEdizioneId(assignmentId, edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("DocenteModulo", assignmentId));
        assignment.setOreAssegnate(request.getOreAssegnate());
        docenteModuloRepository.save(assignment);
        log.info("Ore aggiornate: assignmentId={}, oreAssegnate={}", assignmentId, request.getOreAssegnate());
        return docenteModuloMapper.toDto(assignment);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<UtenteResponse> ottieniStudentiEdizione(Long edizioneId) {
        edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));
        List<Studente> studenti = iscrizioneRepository.findByEdizioneId(edizioneId)
                .stream()
                .filter(i -> i.getStato() == StatoIscrizione.ATTIVA)
                .map(IscrizioneEdizione::getStudente)
                .toList();
        return studenteMapper.toDtoList(studenti);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<DocenteConTotaleOreResponse> ottieniDocentiConOre(Long edizioneId) {
        edizioneRepository.findById(edizioneId)
                .orElseThrow(() -> new ResourceNotFoundException("Edizione", edizioneId));
        List<DocenteModulo> assignments = docenteModuloRepository.findByEdizioneId(edizioneId);

        Map<Docente, Integer> oreTotaliPerDocente = assignments.stream()
                .collect(Collectors.groupingBy(
                        DocenteModulo::getDocente,
                        Collectors.summingInt(DocenteModulo::getOreAssegnate)
                ));

        return oreTotaliPerDocente.entrySet().stream()
                .map(entry -> {
                    Docente d = entry.getKey();
                    return DocenteConTotaleOreResponse.builder()
                            .docenteId(d.getId())
                            .nome(d.getNome())
                            .cognome(d.getCognome())
                            .email(d.getEmail())
                            .totaleOre(entry.getValue())
                            .build();
                })
                .toList();
    }
}
