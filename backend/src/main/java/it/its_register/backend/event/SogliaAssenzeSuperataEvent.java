package it.its_register.backend.event;

import it.its_register.backend.model.Edizione;
import it.its_register.backend.model.Studente;
import lombok.Getter;
import org.springframework.context.ApplicationEvent;

/**
 * Evento pubblicato quando le ore di assenza di uno studente superano la soglia configurata.
 * Può essere generato dall'AssenzaRegistrataEvent (real-time) o dallo scheduler giornaliero.
 */
@Getter
public class SogliaAssenzeSuperataEvent extends ApplicationEvent {

    private final Studente studente;
    private final Edizione edizione;
    private final double   oreAssenzaTotali;

    public SogliaAssenzeSuperataEvent(Object source, Studente studente,
                                       Edizione edizione, double oreAssenzaTotali) {
        super(source);
        this.studente         = studente;
        this.edizione         = edizione;
        this.oreAssenzaTotali = oreAssenzaTotali;
    }
}
