package it.its_register.backend.pattern.state;

import it.its_register.backend.model.Lezione;
import it.its_register.backend.model.StatoLezioneEnum;
import it.its_register.backend.model.Studente;

/**
 * Stato IN_CORSO: la lezione è stata avviata dal tutor.
 * <p>
 * Operazioni consentite: completa (--> COMPLETATA), registraAssenza.
 * Operazioni bloccate: avvia, modifica strutturale.
 * </p>
 */
public class StatoInCorso implements StatoLezione {

    @Override
    public void avvia(Lezione lezione) {
        throw new IllegalStateException("La lezione è già in corso");
    }

    @Override
    public void completa(Lezione lezione) {
        lezione.setStatoEnum(StatoLezioneEnum.COMPLETATA);
    }

    @Override
    public void modifica(Lezione lezione) {
        throw new IllegalStateException("Impossibile modificare una lezione in corso");
    }

    @Override
    public void registraAssenza(Lezione lezione, Studente studente) {
        // Registrazione assenze consentita durante lo svolgimento
    }
}
