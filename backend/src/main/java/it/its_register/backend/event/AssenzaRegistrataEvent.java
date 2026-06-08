package it.its_register.backend.event;

import it.its_register.backend.model.Assenza;
import it.its_register.backend.model.Lezione;
import lombok.Getter;
import org.springframework.context.ApplicationEvent;

/**
 * Evento pubblicato quando il tutor firma una lezione e registra un'assenza.
 * Il listener crea una notifica ASSENZA_REGISTRATA e controlla la soglia ore.
 */
@Getter
public class AssenzaRegistrataEvent extends ApplicationEvent {

    private final Lezione lezione;
    private final Assenza assenza;

    public AssenzaRegistrataEvent(Object source, Lezione lezione, Assenza assenza) {
        super(source);
        this.lezione = lezione;
        this.assenza = assenza;
    }
}
