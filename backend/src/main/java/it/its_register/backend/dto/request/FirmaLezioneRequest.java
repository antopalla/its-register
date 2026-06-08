package it.its_register.backend.dto.request;

import jakarta.validation.Valid;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.util.List;

/**
 * DTO per la firma di una lezione con registrazione delle assenze.
 * Una lista vuota significa che tutti gli studenti erano presenti.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class FirmaLezioneRequest {

    @NotNull(message = "La lista assenze è obbligatoria (può essere vuota)")
    @Valid
    private List<AssenzaRequest> assenze;
}
