package it.its_register.backend.pattern.state;

import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.Studente;

/**
 * Contratto del pattern State per il ciclo di vita di una {@link Lezione}.
 * <p>
 * Ogni implementazione concreta permette o blocca le operazioni in base
 * allo stato corrente. I metodi non consentiti lanciano
 * {@link IllegalStateException} — mappata a HTTP 409 dal GlobalExceptionHandler.
 * </p>
 */
public interface StatoLezione {

    /**
     * Avvia la lezione (PIANIFICATA --> IN_CORSO).
     *
     * @param lezione la lezione su cui applicare la transizione
     * @throws IllegalStateException se la lezione non è in stato PIANIFICATA
     */
    void avvia(Lezione lezione);

    /**
     * Completa la lezione (IN_CORSO --> COMPLETATA).
     *
     * @param lezione la lezione su cui applicare la transizione
     * @throws IllegalStateException se la lezione non è in stato IN_CORSO
     */
    void completa(Lezione lezione);

    /**
     * Permette la modifica dei campi della lezione.
     *
     * @param lezione la lezione da modificare
     * @throws IllegalStateException se la lezione non è in stato PIANIFICATA
     */
    void modifica(Lezione lezione);

    /**
     * Registra un'assenza per uno studente.
     *
     * @param lezione  la lezione in corso
     * @param studente lo studente assente
     * @throws IllegalStateException se la lezione non è in stato IN_CORSO
     */
    void registraAssenza(Lezione lezione, Studente studente);
}
