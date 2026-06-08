package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.UtenteRequest;
import it.its_register.backend.dto.response.CredenzialDownloadResponse;
import it.its_register.backend.dto.response.UtenteResponse;
import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;

import java.util.List;

/**
 * Servizio per la gestione degli utenti.
 */
public interface UtenteService {

    /**
     * Restituisce tutti gli utenti attivi.
     *
     * @return lista di DTO completi (vista ADMIN)
     */
    List<UtenteResponse> ottieniTutti();

    /**
     * Restituisce tutti gli utenti attivi, paginati — per GET /api/users.
     *
     * @param pageable parametri di paginazione (default: size=20, sort=cognome)
     * @return pagina di utenti attivi
     */
    Page<UtenteResponse> ottieniTutti(Pageable pageable);

    /**
     * Crea un nuovo utente, genera username e password temporanea.
     *
     * @param request i dati del nuovo utente
     * @return il DTO con i dati creati e il downloadUrl delle credenziali
     * @throws it.its_register.backend.exception.ConflictException se l'email è già in uso
     */
    CredenzialDownloadResponse crea(UtenteRequest request);

    /**
     * Aggiorna i dati anagrafici di un utente esistente.
     *
     * @param id      l'ID dell'utente
     * @param request i nuovi dati
     * @return il DTO aggiornato
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'utente non esiste
     */
    UtenteResponse aggiorna(Long id, UtenteRequest request);

    /**
     * Disattiva un utente (soft-delete: attivo=false).
     * Le assenze restano per la rendicontazione regionale.
     *
     * @param id l'ID dell'utente da disattivare
     * @throws it.its_register.backend.exception.ResourceNotFoundException se l'utente non esiste
     */
    void elimina(Long id);

    /**
     * Restituisce tutti gli utenti inclusi i disattivati (USR-02).
     *
     * @return lista di tutti gli utenti, attivi e non
     */
    List<UtenteResponse> ottieniTuttiInclusoDisattivi();

    /**
     * Restituisce gli utenti con cui l'utente autenticato può aprire una chat,
     * filtrati dalla matrice di ruolo (CHAT-RUOLO-01).
     *
     * @return lista di DTO degli utenti contattabili
     * @throws it.its_register.backend.exception.ForbiddenException se il ruolo non è riconosciuto
     */
    List<UtenteResponse> contattiChat();
}
