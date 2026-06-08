package it.its_register.backend.dto.response;

import lombok.AllArgsConstructor;
import lombok.Builder;
import lombok.Data;
import lombok.NoArgsConstructor;

/**
 * Docente con totale ore assegnate nell'edizione — usato nel tab Docenti della schermata dettaglio edizione.
 */
@Data
@Builder
@NoArgsConstructor
@AllArgsConstructor
public class DocenteConTotaleOreResponse {

    private Long docenteId;
    private String nome;
    private String cognome;
    private String email;
    private Integer totaleOre;
}
