package it.its_register.backend.service.definition;

import it.its_register.backend.dto.request.FirmaLezioneRequest;
import it.its_register.backend.dto.request.LezioneRequest;
import it.its_register.backend.dto.response.AssenzaResponse;
import it.its_register.backend.dto.response.LezioneResponse;
import it.its_register.backend.dto.response.LezioniStatsResponse;
import it.its_register.backend.pattern.strategy.CalendarioData;

import java.util.List;

/**
 * Servizio per la gestione delle lezioni e del loro ciclo di vita.
 */
public interface LezioneService {

    /**
     * Restituisce tutte le lezioni associate a un'edizione.
     *
     * @param edizioneId l'ID dell'edizione
     * @return lista delle lezioni dell'edizione, in qualsiasi stato
     */
    List<LezioneResponse> ottieniPerEdizione(Long edizioneId);

    /**
     * Crea una nuova lezione in stato PIANIFICATA.
     */
    LezioneResponse crea(LezioneRequest request);

    /**
     * Modifica una lezione — consentito solo in stato PIANIFICATA.
     *
     * @throws IllegalStateException se la lezione non è PIANIFICATA
     */
    LezioneResponse aggiorna(Long id, LezioneRequest request);

    /**
     * Elimina una lezione — consentito solo in stato PIANIFICATA.
     *
     * @param id l'ID della lezione da eliminare
     * @throws IllegalStateException     se la lezione non è PIANIFICATA
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la lezione non esiste
     */
    void elimina(Long id);

    /**
     * Transizione PIANIFICATA → IN_CORSO.
     *
     * @throws IllegalStateException se la lezione non è PIANIFICATA
     */
    LezioneResponse avvia(Long id);

    /**
     * Transizione IN_CORSO → COMPLETATA. Persiste le assenze e pubblica
     * AssenzaRegistrataEvent per ogni studente assente.
     *
     * @throws IllegalStateException se la lezione non è IN_CORSO
     */
    LezioneResponse firma(Long id, FirmaLezioneRequest request);

    /**
     * Aggrega i dati del calendario per l'export siciliafse1420.
     */
    CalendarioData aggregaCalendario(Long edizioneId);

    /**
     * Restituisce le lezioni per l'utente autenticato.
     * STUDENTE → lezioni dell'edizione attiva via IscrizioneEdizione.
     * DOCENTE → lezioni di tutti i moduli assegnati via DocenteModulo.
     * Tutti gli stati inclusi (PIANIFICATA, IN_CORSO, COMPLETATA).
     *
     * @return lista di DTO lezioni per il chiamante
     * @throws it.its_register.backend.exception.ForbiddenException se il ruolo non è STUDENTE né DOCENTE
     */
    List<LezioneResponse> mie();

    /**
     * Aggiorna argomento ed esercizi di una lezione — DOCENTE.
     *
     * @param id        l'ID della lezione
     * @param argomento il nuovo testo dell'argomento
     * @param esercizi  il testo degli esercizi (opzionale, può essere null)
     * @return il DTO della lezione aggiornata
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la lezione non esiste
     */
    LezioneResponse aggiornaArgomento(Long id, String argomento, String esercizi);

    /**
     * Restituisce le assenze registrate per una specifica lezione.
     * Usato dal TUTOR nel registro presenze per mostrare il marcatore assenza per studente.
     *
     * @param lezioneId l'ID della lezione
     * @return lista di AssenzaResponse per ogni studente assente in quella lezione
     * @throws it.its_register.backend.exception.ResourceNotFoundException se la lezione non esiste
     */
    List<AssenzaResponse> ottieniAssenzePerLezione(Long lezioneId);

    /**
     * Restituisce i conteggi delle lezioni per stato per tutte le edizioni ATTIVA.
     * Usato dalla dashboard admin (ADM-01).
     */
    LezioniStatsResponse statisticheLezioni();
}
