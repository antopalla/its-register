package it.its_register.backend.mapper;

import it.its_register.backend.dto.response.DiarioBordoResponse;
import it.its_register.backend.model.DiarioBordo;
import it.its_register.backend.model.StatoDiarioBordo;
import it.its_register.backend.model.Stage;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

class DiarioBordoMapperTest {

    private final DiarioBordoMapper mapper = new DiarioBordoMapperImpl();

    @Test
    @DisplayName("toDto | stageId flat")
    void testToDto_EntitaValida_CampiMappatiCorrettamente() {
        Stage stage = Stage.builder().id(3L).build();
        DiarioBordo diario = DiarioBordo.builder()
                .id(1L)
                .data(LocalDate.now())
                .attivita("test")
                .stato(StatoDiarioBordo.INVIATO)
                .stage(stage)
                .build();

        DiarioBordoResponse dto = mapper.toDto(diario);

        assertEquals(3L, dto.getStageId());
        assertEquals("INVIATO", dto.getStato());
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
