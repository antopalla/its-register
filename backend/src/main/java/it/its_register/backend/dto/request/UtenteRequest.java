package it.its_register.backend.dto.request;

import it.its_register.backend.model.Ruolo;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;

/**
 * DTO per la creazione di un nuovo utente (tutti i ruoli).
 * I campi specifici del ruolo (cf, telefono, dataNascita, annoCorso, ecc.)
 * sono opzionali e vengono applicati in base al ruolo specificato.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class UtenteRequest {

    @NotBlank(message = "Il nome è obbligatorio")
    @Size(max = 100)
    private String nome;

    @NotBlank(message = "Il cognome è obbligatorio")
    @Size(max = 100)
    private String cognome;

    @NotBlank(message = "L'email è obbligatoria")
    @Email(message = "Formato email non valido")
    private String email;

    @NotNull(message = "Il ruolo è obbligatorio")
    private Ruolo ruolo;

    @NotBlank(message = "Il codice fiscale è obbligatorio")
    @Size(min = 16, max = 16, message = "Il codice fiscale deve essere di 16 caratteri")
    @Pattern(regexp = "^[A-Z0-9]{16}$", message = "Codice fiscale non valido (solo lettere maiuscole e cifre)")
    private String cf;

    private String telefono;

    @NotNull(message = "La data di nascita è obbligatoria")
    @Past(message = "La data di nascita deve essere nel passato")
    private LocalDate dataNascita;

    /** Anno di corso (1 o 2) — obbligatorio per STUDENTE. */
    @Min(value = 1) @Max(value = 2)
    private Integer annoCorso;

    /** Specializzazione — opzionale per DOCENTE. */
    private String specializzazione;

    /** ID azienda — obbligatorio per TUTOR_AZ. */
    private Long aziendaId;
}
