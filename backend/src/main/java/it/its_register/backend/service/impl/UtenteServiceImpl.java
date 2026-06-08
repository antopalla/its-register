package it.its_register.backend.service.impl;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.exception.ConflictException;
import it.its_register.backend.exception.ForbiddenException;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.mapper.UtenteMapper;
import it.its_register.backend.mapper.StudenteMapper;
import it.its_register.backend.mapper.DocenteMapper;
import it.its_register.backend.mapper.TutorMapper;
import it.its_register.backend.mapper.TutorAziendaleMapper;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.*;
import it.its_register.backend.util.UtenteGenerator;
import it.its_register.backend.service.definition.CredenzialiService;
import it.its_register.backend.service.definition.CurrentUserService;
import it.its_register.backend.service.definition.PasswordGeneratorService;
import it.its_register.backend.service.definition.UtenteService;
import it.its_register.backend.service.definition.UsernameGeneratorService;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.ArrayList;
import java.util.List;
/**
 * Implementazione di {@link UtenteService} per la gestione degli utenti.
 */
@Slf4j
@Service
@RequiredArgsConstructor
public class UtenteServiceImpl implements UtenteService {

    private final UtenteRepository          utenteRepository;
    private final EdizioneRepository        edizioneRepository;
    private final IscrizioneEdizioneRepository iscrizioneRepository;
    private final AziendaRepository         aziendaRepository;
    private final AssenzaRepository         assenzaRepository;
    private final UtenteMapper              utenteMapper;
    private final StudenteMapper            studenteMapper;
    private final DocenteMapper             docenteMapper;
    private final TutorMapper               tutorMapper;
    private final TutorAziendaleMapper      tutorAziendaleMapper;
    private final UsernameGeneratorService  usernameGeneratorService;
    private final PasswordGeneratorService  passwordGeneratorService;
    private final CredenzialiService        credenzialiService;
    private final CurrentUserService        currentUserService;
    private final UtenteGenerator utenteGenerator;

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<UtenteResponse> ottieniTutti() {
        List<Utente> utenti = utenteRepository.findByAttivoTrue();
        List<UtenteResponse> responses = new ArrayList<>();

        for (Utente utente : utenti) {
            UtenteResponse response = switch (utente) {
                case Studente s -> {
                    UtenteResponse r = studenteMapper.toDto(s);
                    r.setOreAssenza(calcolaOreAssenzaStudente(s));
                    yield r;
                }
                case Docente d -> docenteMapper.toDto(d);
                case Tutor t -> tutorMapper.toDto(t);
                case TutorAziendale ta -> tutorAziendaleMapper.toDto(ta);
                default -> utenteMapper.toDto(utente);
            };
            responses.add(response);
        }

        return responses;
    }

    private double calcolaOreAssenzaStudente(Studente studente) {
        // Somma ore assenza attraverso tutte le iscrizioni attive
        return studente.getIscrizioni().stream()
                .filter(i -> i.getStato() == StatoIscrizione.ATTIVA)
                .mapToDouble(i -> assenzaRepository.calcolaOreTotaliStudente(
                        studente.getId(),
                        i.getEdizione().getId()
                ))
                .sum();
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public Page<UtenteResponse> ottieniTutti(Pageable pageable) {
        return utenteRepository.findByAttivoTrue(pageable).map(utenteMapper::toDto);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<UtenteResponse> ottieniTuttiInclusoDisattivi() {
        List<Utente> utenti = utenteRepository.findAll();
        List<UtenteResponse> responses = new ArrayList<>();
        for (Utente utente : utenti) {
            UtenteResponse response = switch (utente) {
                case Studente s -> {
                    UtenteResponse r = studenteMapper.toDto(s);
                    r.setOreAssenza(calcolaOreAssenzaStudente(s));
                    yield r;
                }
                case Docente d -> docenteMapper.toDto(d);
                case Tutor t -> tutorMapper.toDto(t);
                case TutorAziendale ta -> tutorAziendaleMapper.toDto(ta);
                default -> utenteMapper.toDto(utente);
            };
            responses.add(response);
        }
        return responses;
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public CredenzialDownloadResponse crea(UtenteRequest request) {
        if (utenteRepository.findByEmail(request.getEmail()).isPresent()) {
            throw new ConflictException("Email già in uso: " + request.getEmail());
        }

        String username = usernameGeneratorService.genera(request.getNome(), request.getCognome());
        String password = passwordGeneratorService.genera();

        Utente utente   = utenteGenerator.costruisci(request, username, password);
        utenteRepository.save(utente);

        log.info("Utente creato: username={}, ruolo={}", username, request.getRuolo());
        return credenzialiService.generaFileSingolo(utente, password);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public UtenteResponse aggiorna(Long id, UtenteRequest request) {
        Utente utente = utenteRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Utente", id));

        // Aggiorna i campi comuni
        utente.setNome(request.getNome());
        utente.setCognome(request.getCognome());
        utente.setEmail(request.getEmail());

        // Aggiorna i campi specifici del ruolo
        switch (utente) {
            case Studente s -> {
                if (request.getCf() != null) s.setCf(request.getCf());
                if (request.getTelefono() != null) s.setTelefono(request.getTelefono());
                if (request.getDataNascita() != null) s.setDataNascita(request.getDataNascita());
                if (request.getAnnoCorso() != null) s.setAnnoCorso(request.getAnnoCorso());
            }
            case Docente d -> {
                if (request.getCf() != null) d.setCf(request.getCf());
                if (request.getTelefono() != null) d.setTelefono(request.getTelefono());
                if (request.getDataNascita() != null) d.setDataNascita(request.getDataNascita());
                if (request.getSpecializzazione() != null) d.setSpecializzazione(request.getSpecializzazione());
            }
            case Tutor t -> {
                if (request.getCf() != null) t.setCf(request.getCf());
                if (request.getTelefono() != null) t.setTelefono(request.getTelefono());
                if (request.getDataNascita() != null) t.setDataNascita(request.getDataNascita());
            }
            case TutorAziendale ta -> {
                if (request.getCf() != null) ta.setCf(request.getCf());
                if (request.getTelefono() != null) ta.setTelefono(request.getTelefono());
                if (request.getDataNascita() != null) ta.setDataNascita(request.getDataNascita());
                if (request.getAziendaId() != null) {
                    Azienda azienda = aziendaRepository.findById(request.getAziendaId())
                            .orElseThrow(() -> new ResourceNotFoundException("Azienda", request.getAziendaId()));
                    ta.setAzienda(azienda);
                }
            }
            default -> {
                // ADMIN: base Utente — aggiorna cf, dataNascita, telefono
                if (request.getCf() != null) utente.setCf(request.getCf());
                if (request.getDataNascita() != null) utente.setDataNascita(request.getDataNascita());
                if (request.getTelefono() != null) utente.setTelefono(request.getTelefono());
            }
        }

        utenteRepository.save(utente);
        log.info("Utente aggiornato: id={}", id);

        // Restituisce il DTO usando il mapper corretto per il ruolo
        return switch (utente) {
            case Studente s -> studenteMapper.toDto(s);
            case Docente d -> docenteMapper.toDto(d);
            case Tutor t -> tutorMapper.toDto(t);
            case TutorAziendale ta -> tutorAziendaleMapper.toDto(ta);
            default -> utenteMapper.toDto(utente);
        };
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional
    public void elimina(Long id) {
        Utente utente = utenteRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Utente", id));
        utente.setAttivo(false);
        utenteRepository.save(utente);
        log.info("Utente disattivato (soft-delete): id={}", id);
    }

    /**
     * {@inheritDoc}
     */
    @Override
    @Transactional(readOnly = true)
    public List<UtenteResponse> contattiChat() {
        List<Utente> risultato = new ArrayList<>();
        String ruolo = currentUserService.getCurrentUserRole();
        // getCurrentUserRole() ritorna il claim grezzo del JWT senza prefisso "ROLE_"
        // (es. "ADMIN", "TUTOR") — non usare "ROLE_X" nei case.
        switch (ruolo) {
            case "ADMIN" -> {
                risultato.addAll(utenteRepository.findAttiviByTipo(Utente.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Tutor.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(TutorAziendale.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Docente.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Studente.class));
            }
            case "TUTOR" -> {
                risultato.addAll(utenteRepository.findAttiviByTipo(Utente.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(TutorAziendale.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Docente.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Studente.class));
            }
            case "DOCENTE" -> {
                risultato.addAll(utenteRepository.findAttiviByTipo(Utente.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Tutor.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(TutorAziendale.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Docente.class));
            }
            case "TUTOR_AZ" -> {
                risultato.addAll(utenteRepository.findAttiviByTipo(Utente.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(Tutor.class));
            }
            case "STUDENTE" -> {
                risultato.addAll(utenteRepository.findAttiviByTipo(Tutor.class));
                risultato.addAll(utenteRepository.findAttiviByTipo(TutorAziendale.class));
            }
            default -> throw new ForbiddenException("Ruolo non riconosciuto: " + ruolo);
        }
        return utenteMapper.toDtoList(risultato);
    }

}
