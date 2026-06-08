package it.its_register.backend.dto.request;

import it.its_register.backend.model.TipoVoto;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * DTO per l'inserimento di un voto da parte del docente.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class VotoRequest {

    @NotNull(message = "Lo studente è obbligatorio")
    @Positive
    private Long studenteId;

    @NotNull(message = "Il modulo è obbligatorio")
    @Positive
    private Long moduloId;

    @NotNull(message = "Il valore del voto è obbligatorio")
    @DecimalMin(value = "0.0", message = "Il voto non può essere negativo")
    @DecimalMax(value = "10.0", message = "Il voto non può superare 10")
    private Double valore;

    @NotNull(message = "Il tipo di voto è obbligatorio")
    private TipoVoto tipo;

    private String note;
}
