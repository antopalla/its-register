package it.its_register.backend.event;

import it.its_register.backend.model.Circolare;
import it.its_register.backend.model.Utente;
import lombok.Getter;
import org.springframework.context.ApplicationEvent;

import java.util.List;

/**
 * Evento pubblicato quando una circolare viene pubblicata.
 * I destinatari sono già risolti dal CircolareService prima della pubblicazione.
 */
@Getter
public class CircolarePublicataEvent extends ApplicationEvent {

    private final Circolare circolare;
    private final List<Utente> destinatari;

    public CircolarePublicataEvent(Object source, Circolare circolare, List<Utente> destinatari) {
        super(source);
        this.circolare   = circolare;
        this.destinatari = destinatari;
    }
}
