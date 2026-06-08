package it.its_register.backend.event;

import it.its_register.backend.model.PasswordResetRequest;
import lombok.Getter;
import org.springframework.context.ApplicationEvent;

/**
 * Evento pubblicato quando un utente richiede il reset della password.
 * Il listener notifica tutti gli admin via WebSocket.
 */
@Getter
public class PasswordResetRichiestoEvent extends ApplicationEvent {

    private final PasswordResetRequest resetRequest;

    public PasswordResetRichiestoEvent(Object source, PasswordResetRequest resetRequest) {
        super(source);
        this.resetRequest = resetRequest;
    }
}
