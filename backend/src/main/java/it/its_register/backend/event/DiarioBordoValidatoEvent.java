package it.its_register.backend.event;

import it.its_register.backend.model.DiarioBordo;
import lombok.Getter;
import org.springframework.context.ApplicationEvent;

/**
 * Evento pubblicato quando un tutor aziendale valida una voce del diario di bordo.
 * Il listener crea una notifica DIARIO_VALIDATO per lo studente.
 */
@Getter
public class DiarioBordoValidatoEvent extends ApplicationEvent {

    private final DiarioBordo diarioBordo;

    public DiarioBordoValidatoEvent(Object source, DiarioBordo diarioBordo) {
        super(source);
        this.diarioBordo = diarioBordo;
    }
}
