package it.its_register.backend.pattern.state;

import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.Studente;

/**
 * Stato COMPLETATA: stato terminale — la lezione è firmata e in sola lettura assoluta.
 * <p>
 * Tutti i metodi lanciano {@link IllegalStateException}.
 * Una lezione completata contribuisce al calcolo delle ore per l'export siciliafse1420
 * e non può essere alterata in nessun modo.
 * </p>
 */
public class StatoCompletata implements StatoLezione {

    @Override
    public void avvia(Lezione lezione) {
        throw new IllegalStateException("La lezione è già completata");
    }

    @Override
    public void completa(Lezione lezione) {
        throw new IllegalStateException("La lezione è già completata");
    }

    @Override
    public void modifica(Lezione lezione) {
        throw new IllegalStateException("Impossibile modificare una lezione già completata");
    }

    @Override
    public void registraAssenza(Lezione lezione, Studente studente) {
        throw new IllegalStateException("Impossibile registrare assenze su una lezione già completata");
    }
}
