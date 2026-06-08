package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.StageResponse;
import it.its_register.backend.model.*;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class StageMapperTest {

    private final StageMapper mapper = new StageMapperImpl();

    @Test
    @DisplayName("toDto | null restituisce null")
    void testToDto_Null_RestitoisceNull() {
        assertNull(mapper.toDto(null));
    }

    @Test
    @DisplayName("toDto | campi flat correttamente mappati")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Studente studente = new Studente();
        studente.setId(1L);
        studente.setNome("M");
        studente.setCognome("R");
        Azienda azienda = Azienda.builder().id(2L).ragioneSociale("Az Srl").build();
        Stage stage = Stage.builder()
                .id(10L)
                .stato(StatoStage.ATTIVO)
                .studente(studente)
                .azienda(azienda)
                .dataInizio(LocalDate.now())
                .build();

        StageResponse dto = mapper.toDto(stage);

        assertEquals(10L, dto.getId());
        assertEquals(1L, dto.getStudenteId());
        assertEquals(2L, dto.getAziendaId());
        assertEquals("Az Srl", dto.getAziendaNome());
        assertEquals("ATTIVO", dto.getStato());
    }

    @Test
    @DisplayName("toDtoList | null input restituisce null")
    void testToDtoList_Null_RestitoisceNull() {
        assertNull(mapper.toDtoList(null));
    }

    @Test
    @DisplayName("toDtoList | lista vuota restituisce lista vuota")
    void testToDtoList_Empty_ListaVuotaRestituita() {
        assertTrue(mapper.toDtoList(List.of()).isEmpty());
    }
}
