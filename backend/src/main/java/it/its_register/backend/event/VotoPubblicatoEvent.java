package it.its_register.backend.event;

import it.its_register.backend.model.Studente;
import it.its_register.backend.model.Voto;
import lombok.Getter;
import org.springframework.context.ApplicationEvent;

/**
 * Evento pubblicato quando un docente inserisce un voto.
 * Il listener crea una notifica VOTO_PUBBLICATO per lo studente.
 */
@Getter
public class VotoPubblicatoEvent extends ApplicationEvent {

    private final Voto    voto;
    private final Studente studente;

    public VotoPubblicatoEvent(Object source, Voto voto, Studente studente) {
        super(source);
        this.voto     = voto;
        this.studente = studente;
    }
}
