package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.UtenteResponse;
import it.its_register.backend.model.Docente;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

/**
 * Test unitari per {@link DocenteMapper}.
 * <p>
 * Verifica che la specializzazione venga mappata correttamente e che il ruolo
 * sia impostato al valore fisso "DOCENTE". I campi non pertinenti al docente
 * (annoCorso, aziendaId, ecc.) devono essere {@code null}.
 * </p>
 */
class DocenteMapperTest {

    private final DocenteMapper mapper = new DocenteMapperImpl();

    @Test
    @DisplayName("toDto | docente con tutti i campi | ruolo e specializzazione corretti")
    void testToDto_DocenteCompleto_RuoloESpecializzazioneCorretti() {
        Docente docente = new Docente();
        docente.setId(1L);
        docente.setUsername("docente_mario");
        docente.setNome("Mario");
        docente.setCognome("Rossi");
        docente.setEmail("mario@its.it");
        docente.setAttivo(true);
        docente.setSpecializzazione("Informatica");

        UtenteResponse dto = mapper.toDto(docente);

        assertNotNull(dto);
        assertEquals(1L, dto.getId());
        assertEquals("docente_mario", dto.getUsername());
        assertEquals("Mario", dto.getNome());
        assertEquals("Rossi", dto.getCognome());
        assertEquals("DOCENTE", dto.getRuolo());
        assertEquals("Informatica", dto.getSpecializzazione());
        assertTrue(dto.isAttivo());
    }

    @Test
    @DisplayName("toDto | campi non pertinenti al docente | null nei campi studente/azienda")
    void testToDto_CampiNonPertinenti_NullNeiCampiStudenteEAzienda() {
        Docente docente = new Docente();
        docente.setId(2L);
        docente.setUsername("d2");

        UtenteResponse dto = mapper.toDto(docente);

        assertNull(dto.getAnnoCorso());
        assertNull(dto.getAziendaId());
        assertNull(dto.getAziendaNome());
        assertNull(dto.getDownloadUrl());
    }

    @Test
    @DisplayName("toDto | null input | restituisce null")
    void testToDto_NullInput_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDtoList | lista di due docenti | stessa dimensione")
    void testToDtoList_ListaDiDueDocenti_StessaDimensione() {
        Docente d1 = new Docente();
        d1.setId(1L);
        d1.setUsername("d1");
        Docente d2 = new Docente();
        d2.setId(2L);
        d2.setUsername("d2");

        List<UtenteResponse> result = mapper.toDtoList(List.of(d1, d2));

        assertEquals(2, result.size());
        assertEquals("DOCENTE", result.get(0).getRuolo());
        assertEquals("DOCENTE", result.get(1).getRuolo());
    }

    @Test
    @DisplayName("toDtoList | lista vuota | restituisce lista vuota")
    void testToDtoList_ListaVuota_RestitoisceListaVuota() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }

    @Test
    @DisplayName("toDtoList | null | restituisce null")
    void testToDtoList_Null_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }
}
