package it.its_register.backend.util;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.exception.ResourceNotFoundException;
import it.its_register.backend.exception.UnsupportedRoleException;
import it.its_register.backend.model.*;
import it.its_register.backend.repository.AziendaRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Component;

/**
 * Factory per la costruzione di istanze {@link Utente} (e sottoclassi) a partire da
 * una {@link UtenteRequest}. Centralizza la logica di creazione condivisa tra
 * {@code UtenteServiceImpl} e {@code ImportazioneServiceImpl}, incluso il
 * branch ADMIN che imposta {@code cf}, {@code dataNascita} e {@code telefono}.
 */
@Component
@RequiredArgsConstructor
public class UtenteGenerator {

    private final AziendaRepository aziendaRepository;
    private final PasswordEncoder   passwordEncoder;

    /**
     * Costruisce un'istanza di {@link Utente} (o sottoclasse) in base al ruolo
     * specificato nella request. L'istanza non è ancora persistita.
     *
     * @param request  i dati del nuovo utente
     * @param username lo username già generato
     * @param password la password in chiaro (sarà codificata internamente)
     * @return l'entità configurata, non ancora salvata
     * @throws UnsupportedRoleException se il ruolo non è gestito
     */
    public Utente costruisci(UtenteRequest request, String username, String password) {
        return switch (request.getRuolo()) {
            case STUDENTE -> {
                Studente s = new Studente();
                s.setNome(request.getNome());
                s.setCognome(request.getCognome());
                s.setEmail(request.getEmail());
                s.setUsername(username);
                s.setPasswordHash(passwordEncoder.encode(password));
                s.setCf(request.getCf());
                s.setTelefono(request.getTelefono());
                s.setDataNascita(request.getDataNascita());
                s.setAnnoCorso(request.getAnnoCorso() != null ? request.getAnnoCorso() : 1);
                s.setAttivo(true);
                s.setPasswordDaModificare(true);
                yield s;
            }
            case DOCENTE -> {
                Docente d = new Docente();
                d.setNome(request.getNome());
                d.setCognome(request.getCognome());
                d.setEmail(request.getEmail());
                d.setUsername(username);
                d.setPasswordHash(passwordEncoder.encode(password));
                d.setCf(request.getCf());
                d.setTelefono(request.getTelefono());
                d.setDataNascita(request.getDataNascita());
                d.setSpecializzazione(request.getSpecializzazione());
                d.setAttivo(true);
                d.setPasswordDaModificare(true);
                yield d;
            }
            case TUTOR -> {
                Tutor t = new Tutor();
                t.setNome(request.getNome());
                t.setCognome(request.getCognome());
                t.setEmail(request.getEmail());
                t.setUsername(username);
                t.setPasswordHash(passwordEncoder.encode(password));
                t.setCf(request.getCf());
                t.setTelefono(request.getTelefono());
                t.setDataNascita(request.getDataNascita());
                t.setAttivo(true);
                t.setPasswordDaModificare(true);
                yield t;
            }
            case TUTOR_AZ -> {
                TutorAziendale ta = new TutorAziendale();
                ta.setNome(request.getNome());
                ta.setCognome(request.getCognome());
                ta.setEmail(request.getEmail());
                ta.setUsername(username);
                ta.setPasswordHash(passwordEncoder.encode(password));
                ta.setCf(request.getCf());
                ta.setTelefono(request.getTelefono());
                ta.setDataNascita(request.getDataNascita());
                ta.setAttivo(true);
                ta.setPasswordDaModificare(true);
                if (request.getAziendaId() != null) {
                    Azienda azienda = aziendaRepository.findById(request.getAziendaId())
                            .orElseThrow(() -> new ResourceNotFoundException("Azienda", request.getAziendaId()));
                    ta.setAzienda(azienda);
                }
                yield ta;
            }
            case ADMIN -> {
                Utente u = new Utente();
                u.setNome(request.getNome());
                u.setCognome(request.getCognome());
                u.setEmail(request.getEmail());
                u.setUsername(username);
                u.setPasswordHash(passwordEncoder.encode(password));
                u.setCf(request.getCf());
                u.setDataNascita(request.getDataNascita());
                u.setTelefono(request.getTelefono());
                u.setAttivo(true);
                u.setPasswordDaModificare(true);
                yield u;
            }
            default -> throw new UnsupportedRoleException(request.getRuolo().name());
        };
    }
}
