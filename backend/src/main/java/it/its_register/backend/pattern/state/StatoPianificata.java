package it.its_register.backend.pattern.state;

import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.StatoLezioneEnum;
import it.its_register.backend.model.Studente;

/**
 * Stato PIANIFICATA: la lezione è creata ma non ancora avviata.
 * <p>
 * Operazioni consentite: avvia (--> IN_CORSO), modifica.
 * Operazioni bloccate: completa, registraAssenza.
 * </p>
 */
public class StatoPianificata implements StatoLezione {

    @Override
    public void avvia(Lezione lezione) {
        lezione.setStatoEnum(StatoLezioneEnum.IN_CORSO);
    }

    @Override
    public void completa(Lezione lezione) {
        throw new IllegalStateException("Impossibile completare una lezione non ancora avviata");
    }

    @Override
    public void modifica(Lezione lezione) {
        // Modifica consentita in stato PIANIFICATA
    }

    @Override
    public void registraAssenza(Lezione lezione, Studente studente) {
        throw new IllegalStateException("Impossibile registrare assenze su una lezione non ancora avviata");
    }
}
